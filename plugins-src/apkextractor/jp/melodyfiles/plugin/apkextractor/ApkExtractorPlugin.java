package jp.melodyfiles.plugin.apkextractor;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * APK吸い出しプラグイン（MelodyFiles 拡張機能）。
 *
 * ホスト側の約束事（DexClassLoader で読み、リフレクションで呼ぶ）:
 *   public static String pluginName()
 *   public static String pluginDesc()
 *   public static String onEnabled(Context)
 *   public static void onOpen(Activity)
 *
 * プラグインファイルは classes.dex と plugin.json をルートに含む jar。
 */
public class ApkExtractorPlugin {

    private static final Handler UI = new Handler(Looper.getMainLooper());

    private static Activity activity;
    private static AlertDialog dialog;
    private static AlertDialog progressDialog;
    private static EditText searchInput;
    private static CheckBox systemCheck;
    private static TextView statusText;
    private static ProgressBar loadingBar;
    private static ListView listView;
    private static AppAdapter adapter;
    private static final List<AppEntry> allApps = new ArrayList<AppEntry>();
    private static final List<AppEntry> shownApps = new ArrayList<AppEntry>();
    private static boolean loaded = false;
    private static boolean loading = false;
    private static volatile boolean cancelled = false;
    private static volatile boolean extracting = false;

    public static String pluginName() {
        return "APK吸い出し";
    }

    public static String pluginDesc() {
        return "インストール済みアプリのAPKを保存する。ONの行を押すと開く。右のON/OFFで切り替え";
    }

    public static String onEnabled(Context ctx) {
        return "APK吸い出しが有効になりました。ONの行を押すと開きます";
    }

    public static void onOpen(Activity act) {
        if (act == null) return;
        activity = act;
        if (dialog != null && dialog.isShowing()) return;

        float density = act.getResources().getDisplayMetrics().density;
        int pad = dp(16, density);
        int small = dp(8, density);

        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, small, pad, 0);

        searchInput = new EditText(act);
        searchInput.setHint("アプリ名・パッケージ名で検索");
        searchInput.setSingleLine(true);
        root.addView(searchInput, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        systemCheck = new CheckBox(act);
        systemCheck.setText("システムアプリも表示");
        systemCheck.setChecked(false);
        root.addView(systemCheck, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        statusText = new TextView(act);
        statusText.setTextSize(13);
        statusText.setPadding(0, small / 2, 0, small / 2);
        root.addView(statusText, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        loadingBar = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        loadingBar.setIndeterminate(true);
        root.addView(loadingBar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        adapter = new AppAdapter(act);
        listView = new ListView(act);
        listView.setAdapter(adapter);
        listView.setDividerHeight(Math.max(1, dp(1, density) / 2));
        root.addView(listView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(430, density)));

        searchInput.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) { }
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                applyFilter();
            }
            @Override public void afterTextChanged(Editable s) { }
        });
        systemCheck.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                applyFilter();
            }
        });
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override public void onItemClick(AdapterView<?> parent, View view, int position, long id) {
                if (position < 0 || position >= shownApps.size()) return;
                showConfirm(shownApps.get(position));
            }
        });

        dialog = new AlertDialog.Builder(act)
                .setTitle("APK吸い出し")
                .setView(root)
                .setNegativeButton("閉じる", null)
                .create();
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface d) {
                if (dialog == d) dialog = null;
            }
        });
        dialog.show();

        if (loaded) {
            loadingBar.setVisibility(View.GONE);
            applyFilter();
        } else {
            statusText.setText("読み込み中…");
            loadApps(act);
        }
    }

    private static int dp(int value, float density) {
        return Math.round(value * density);
    }

    private static void loadApps(final Activity act) {
        if (loading) return;
        loading = true;
        new Thread(new Runnable() {
            @Override public void run() {
                final List<AppEntry> result = new ArrayList<AppEntry>();
                String error = null;
                try {
                    PackageManager pm = act.getPackageManager();
                    List<PackageInfo> packages = pm.getInstalledPackages(0);
                    for (PackageInfo info : packages) {
                        if (info == null || info.applicationInfo == null) continue;
                        ApplicationInfo ai = info.applicationInfo;
                        if (ai.sourceDir == null || ai.sourceDir.length() == 0) continue;
                        AppEntry entry = new AppEntry();
                        CharSequence label = ai.loadLabel(pm);
                        entry.label = label == null ? info.packageName : label.toString();
                        entry.packageName = info.packageName == null ? "" : info.packageName;
                        entry.version = versionText(info);
                        entry.sourceDir = ai.sourceDir;
                        entry.splitDirs = new ArrayList<String>();
                        if (ai.splitSourceDirs != null) {
                            for (String split : ai.splitSourceDirs) {
                                if (split != null && split.length() > 0) entry.splitDirs.add(split);
                            }
                        }
                        entry.system = (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0
                                || (ai.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0;
                        entry.totalSize = fileLength(entry.sourceDir);
                        for (String split : entry.splitDirs) entry.totalSize += fileLength(split);
                        try {
                            entry.icon = ai.loadIcon(pm);
                        } catch (Throwable ignored) {
                            entry.icon = null;
                        }
                        result.add(entry);
                    }
                    Collections.sort(result, new Comparator<AppEntry>() {
                        @Override public int compare(AppEntry a, AppEntry b) {
                            int byLabel = String.CASE_INSENSITIVE_ORDER.compare(a.label, b.label);
                            if (byLabel != 0) return byLabel;
                            return a.packageName.compareTo(b.packageName);
                        }
                    });
                } catch (Throwable t) {
                    error = messageOf(t);
                }
                final String loadError = error;
                UI.post(new Runnable() {
                    @Override public void run() {
                        loading = false;
                        if (loadError != null) {
                            loaded = false;
                            if (loadingBar != null) loadingBar.setVisibility(View.GONE);
                            if (statusText != null) statusText.setText("読み込みに失敗しました: " + loadError);
                            return;
                        }
                        allApps.clear();
                        allApps.addAll(result);
                        loaded = true;
                        if (loadingBar != null) loadingBar.setVisibility(View.GONE);
                        applyFilter();
                    }
                });
            }
        }, "apk-extractor-load").start();
    }

    private static String versionText(PackageInfo info) {
        if (info.versionName != null && info.versionName.length() > 0) return info.versionName;
        long code;
        if (Build.VERSION.SDK_INT >= 28) {
            code = info.getLongVersionCode();
        } else {
            code = info.versionCode;
        }
        return String.valueOf(code);
    }

    private static long fileLength(String path) {
        try {
            File f = new File(path);
            return f.isFile() ? f.length() : 0L;
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    private static void applyFilter() {
        if (adapter == null || statusText == null) return;
        String query = searchInput == null ? "" : searchInput.getText().toString().trim().toLowerCase(Locale.ROOT);
        boolean showSystem = systemCheck != null && systemCheck.isChecked();
        shownApps.clear();
        for (AppEntry entry : allApps) {
            if (!showSystem && entry.system) continue;
            if (query.length() > 0
                    && !entry.label.toLowerCase(Locale.ROOT).contains(query)
                    && !entry.packageName.toLowerCase(Locale.ROOT).contains(query)) {
                continue;
            }
            shownApps.add(entry);
        }
        adapter.notifyDataSetChanged();
        if (!loaded) {
            statusText.setText("読み込み中…");
        } else if (shownApps.isEmpty()) {
            statusText.setText("該当するアプリがありません");
        } else {
            statusText.setText(shownApps.size() + "件");
        }
    }

    private static void showConfirm(final AppEntry entry) {
        if (activity == null || extracting) return;
        File destDir = destinationDir();
        StringBuilder message = new StringBuilder();
        message.append(entry.label).append("\n");
        message.append(entry.packageName).append("\n");
        message.append("バージョン: ").append(entry.version).append("\n");
        message.append("合計: ").append(formatSize(entry.totalSize)).append("\n\n");
        message.append("保存先:\n").append(destDir.getAbsolutePath()).append("/\n");
        if (entry.splitDirs.isEmpty()) {
            message.append(baseFileName(entry)).append("\n\n");
        } else {
            message.append(folderName(entry)).append("/\n\n");
        }
        message.append("内訳:\n");
        message.append("本体 base.apk: ").append(formatSize(fileLength(entry.sourceDir)));
        for (String split : entry.splitDirs) {
            message.append("\n分割 ").append(new File(split).getName())
                    .append(": ").append(formatSize(fileLength(split)));
        }
        message.append("\n\n同名がある場合は上書きせず、(1) のように別名で保存します。");

        new AlertDialog.Builder(activity)
                .setTitle("APKを吸い出す")
                .setMessage(message.toString())
                .setNegativeButton("キャンセル", null)
                .setPositiveButton("吸い出す", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        startExtract(entry);
                    }
                })
                .show();
    }

    private static File destinationDir() {
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        return new File(new File(downloads, "MelodyFiles"), "APK");
    }

    private static String baseFileName(AppEntry entry) {
        return safeName(entry.label, entry.packageName) + "_" + safeName(entry.version, "unknown") + ".apk";
    }

    private static String folderName(AppEntry entry) {
        return safeName(entry.label, entry.packageName) + "_" + safeName(entry.version, "unknown");
    }

    private static String safeName(String value, String fallback) {
        String s = value == null ? "" : value.trim();
        s = s.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "_");
        while (s.startsWith(".") || s.startsWith(" ")) s = s.substring(1);
        while (s.endsWith(".") || s.endsWith(" ")) s = s.substring(0, s.length() - 1);
        if (s.length() == 0) s = fallback == null ? "app" : fallback.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "_");
        if (s.length() > 80) s = s.substring(0, 80).trim();
        if (s.length() == 0) s = "app";
        return s;
    }

    private static void startExtract(final AppEntry entry) {
        if (activity == null || extracting) return;
        extracting = true;
        cancelled = false;

        float density = activity.getResources().getDisplayMetrics().density;
        int pad = dp(20, density);
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, dp(8, density), pad, 0);
        final TextView progressText = new TextView(activity);
        progressText.setText("準備中…");
        root.addView(progressText);
        final ProgressBar bar = new ProgressBar(activity, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(1000);
        bar.setProgress(0);
        root.addView(bar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        progressDialog = new AlertDialog.Builder(activity)
                .setTitle("吸い出し中")
                .setView(root)
                .setCancelable(false)
                .setNegativeButton("キャンセル", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        cancelled = true;
                        progressText.setText("キャンセル中…");
                    }
                })
                .create();
        progressDialog.show();

        new Thread(new Runnable() {
            @Override public void run() {
                File completed = null;
                String error = null;
                try {
                    completed = extract(entry, new ProgressSink() {
                        @Override public void onProgress(final long done, final long total) {
                            UI.post(new Runnable() {
                                @Override public void run() {
                                    int permille = total <= 0 ? 1000 : (int) Math.min(1000L, done * 1000L / total);
                                    bar.setProgress(permille);
                                    progressText.setText((permille / 10) + "%  "
                                            + formatSize(done) + " / " + formatSize(total));
                                }
                            });
                        }
                    });
                } catch (Throwable t) {
                    error = messageOf(t);
                }
                final File doneFile = completed;
                final String doneError = error;
                UI.post(new Runnable() {
                    @Override public void run() {
                        extracting = false;
                        if (progressDialog != null) {
                            progressDialog.dismiss();
                            progressDialog = null;
                        }
                        if (activity == null) return;
                        if (doneError == null && doneFile != null) {
                            new AlertDialog.Builder(activity)
                                    .setTitle("吸い出し完了")
                                    .setMessage("保存先:\n" + doneFile.getAbsolutePath())
                                    .setPositiveButton("閉じる", null)
                                    .show();
                        } else {
                            String reason = doneError == null ? "不明なエラー" : doneError;
                            if (Build.VERSION.SDK_INT >= 30 && !Environment.isExternalStorageManager()) {
                                reason += "\n\n保存先へ書けない場合は、MelodyFiles の全ファイルアクセス許可を確認してください。";
                            }
                            new AlertDialog.Builder(activity)
                                    .setTitle(cancelled ? "キャンセルしました" : "吸い出しに失敗しました")
                                    .setMessage(reason)
                                    .setPositiveButton("閉じる", null)
                                    .show();
                        }
                    }
                });
            }
        }, "apk-extractor-copy").start();
    }

    private interface ProgressSink {
        void onProgress(long done, long total);
    }

    private static File extract(AppEntry entry, ProgressSink sink) throws IOException {
        File destDir = destinationDir();
        if (!destDir.isDirectory() && !destDir.mkdirs() && !destDir.isDirectory()) {
            throw new IOException("保存先フォルダを作れません: " + destDir.getAbsolutePath());
        }

        List<File> sources = new ArrayList<File>();
        sources.add(new File(entry.sourceDir));
        for (String split : entry.splitDirs) sources.add(new File(split));
        long total = 0L;
        for (File source : sources) {
            if (!source.isFile()) throw new IOException("APKが見つかりません: " + source.getAbsolutePath());
            total += source.length();
        }
        if (sink != null) sink.onProgress(0L, total);

        String stamp = String.valueOf(System.currentTimeMillis());
        if (entry.splitDirs.isEmpty()) {
            File finalFile = uniqueFile(destDir, baseFileName(entry));
            File tempFile = new File(destDir, "." + finalFile.getName() + ".tmp-" + stamp);
            try {
                copyWithProgress(sources.get(0), tempFile, 0L, total, sink);
                checkCancelled();
                if (!tempFile.renameTo(finalFile)) {
                    throw new IOException("保存先へ確定できません: " + finalFile.getAbsolutePath());
                }
                return finalFile;
            } catch (IOException e) {
                deleteQuietly(tempFile);
                throw e;
            } catch (RuntimeException e) {
                deleteQuietly(tempFile);
                throw e;
            }
        }

        File finalDir = uniqueDir(destDir, folderName(entry));
        File tempDir = new File(destDir, "." + finalDir.getName() + ".tmp-" + stamp);
        if (!tempDir.mkdirs() && !tempDir.isDirectory()) {
            throw new IOException("作業フォルダを作れません: " + tempDir.getAbsolutePath());
        }
        try {
            Set<String> usedNames = new HashSet<String>();
            long done = 0L;
            for (int i = 0; i < sources.size(); i++) {
                checkCancelled();
                File source = sources.get(i);
                String name;
                if (i == 0) {
                    name = "base.apk";
                } else {
                    name = safeFileName(source.getName());
                    if (!name.toLowerCase(Locale.ROOT).endsWith(".apk")) name += ".apk";
                }
                name = uniqueNameInSet(name, usedNames);
                File target = new File(tempDir, name);
                copyWithProgress(source, target, done, total, sink);
                done += source.length();
                if (sink != null) sink.onProgress(done, total);
            }
            checkCancelled();
            if (!tempDir.renameTo(finalDir)) {
                throw new IOException("保存先へ確定できません: " + finalDir.getAbsolutePath());
            }
            return finalDir;
        } catch (IOException e) {
            deleteRecursively(tempDir);
            throw e;
        } catch (RuntimeException e) {
            deleteRecursively(tempDir);
            throw e;
        }
    }

    private static void checkCancelled() throws IOException {
        if (cancelled) throw new IOException("キャンセルされました");
    }

    private static long copyWithProgress(File source, File target, long doneBefore, long total,
                                         ProgressSink sink) throws IOException {
        InputStream in = null;
        OutputStream out = null;
        long done = doneBefore;
        try {
            in = new FileInputStream(source);
            FileOutputStream fileOut = new FileOutputStream(target);
            out = fileOut;
            byte[] buffer = new byte[128 * 1024];
            int read;
            while ((read = in.read(buffer)) > 0) {
                checkCancelled();
                out.write(buffer, 0, read);
                done += read;
                if (sink != null) sink.onProgress(done, total);
            }
            out.flush();
            try {
                fileOut.getFD().sync();
            } catch (IOException ignored) {
            }
            return done;
        } finally {
            if (out != null) {
                try { out.close(); } catch (IOException ignored) { }
            }
            if (in != null) {
                try { in.close(); } catch (IOException ignored) { }
            }
        }
    }

    private static File uniqueFile(File dir, String name) {
        File candidate = new File(dir, name);
        if (!candidate.exists()) return candidate;
        int dot = name.lastIndexOf('.');
        String stem = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        for (int i = 1; ; i++) {
            candidate = new File(dir, stem + " (" + i + ")" + ext);
            if (!candidate.exists()) return candidate;
        }
    }

    private static File uniqueDir(File dir, String name) {
        File candidate = new File(dir, name);
        if (!candidate.exists()) return candidate;
        for (int i = 1; ; i++) {
            candidate = new File(dir, name + " (" + i + ")");
            if (!candidate.exists()) return candidate;
        }
    }

    private static String safeFileName(String name) {
        String s = name == null ? "split.apk" : name.trim();
        s = s.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "_");
        if (s.length() == 0 || ".".equals(s) || "..".equals(s)) s = "split.apk";
        return s;
    }

    private static String uniqueNameInSet(String name, Set<String> used) {
        if (used.add(name)) return name;
        int dot = name.lastIndexOf('.');
        String stem = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        for (int i = 1; ; i++) {
            String candidate = stem + " (" + i + ")" + ext;
            if (used.add(candidate)) return candidate;
        }
    }

    private static void deleteQuietly(File file) {
        try {
            if (file != null && file.exists()) file.delete();
        } catch (Throwable ignored) {
        }
    }

    private static void deleteRecursively(File file) {
        try {
            if (file == null || !file.exists()) return;
            if (file.isDirectory()) {
                File[] children = file.listFiles();
                if (children != null) {
                    for (File child : children) deleteRecursively(child);
                }
            }
            file.delete();
        } catch (Throwable ignored) {
        }
    }

    private static String formatSize(long bytes) {
        if (bytes < 1024L) return bytes + " B";
        double kb = bytes / 1024.0;
        if (kb < 1024.0) return String.format(Locale.US, "%.1f KB", kb);
        double mb = kb / 1024.0;
        if (mb < 1024.0) return String.format(Locale.US, "%.1f MB", mb);
        return String.format(Locale.US, "%.2f GB", mb / 1024.0);
    }

    private static String messageOf(Throwable t) {
        String message = t.getMessage();
        if (message == null || message.length() == 0) message = t.getClass().getSimpleName();
        return message;
    }

    private static class AppEntry {
        String label;
        String packageName;
        String version;
        String sourceDir;
        List<String> splitDirs;
        long totalSize;
        boolean system;
        Drawable icon;
    }

    private static class AppAdapter extends BaseAdapter {
        private final Activity act;
        private final float density;

        AppAdapter(Activity act) {
            this.act = act;
            this.density = act.getResources().getDisplayMetrics().density;
        }

        @Override public int getCount() { return shownApps.size(); }
        @Override public Object getItem(int position) { return shownApps.get(position); }
        @Override public long getItemId(int position) { return position; }

        @Override public View getView(int position, View convertView, ViewGroup parent) {
            LinearLayout row;
            ImageView icon;
            TextView name;
            TextView detail;
            if (convertView instanceof LinearLayout && convertView.getTag() instanceof Holder) {
                row = (LinearLayout) convertView;
                Holder holder = (Holder) convertView.getTag();
                icon = holder.icon;
                name = holder.name;
                detail = holder.detail;
            } else {
                row = new LinearLayout(act);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                int pad = dp(8, density);
                row.setPadding(pad, pad, pad, pad);

                icon = new ImageView(act);
                int iconSize = dp(42, density);
                row.addView(icon, new LinearLayout.LayoutParams(iconSize, iconSize));

                LinearLayout texts = new LinearLayout(act);
                texts.setOrientation(LinearLayout.VERTICAL);
                texts.setPadding(dp(10, density), 0, 0, 0);
                name = new TextView(act);
                name.setTextSize(16);
                name.setTypeface(Typeface.DEFAULT_BOLD);
                name.setSingleLine(true);
                name.setEllipsize(android.text.TextUtils.TruncateAt.END);
                detail = new TextView(act);
                detail.setTextSize(12);
                detail.setSingleLine(false);
                texts.addView(name, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                texts.addView(detail, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                row.addView(texts, new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

                Holder holder = new Holder();
                holder.icon = icon;
                holder.name = name;
                holder.detail = detail;
                row.setTag(holder);
            }

            AppEntry entry = shownApps.get(position);
            if (entry.icon != null) {
                icon.setImageDrawable(entry.icon);
            } else {
                icon.setImageDrawable(null);
            }
            name.setText(entry.label);
            String kind = entry.splitDirs.isEmpty()
                    ? "本体のみ"
                    : "本体＋分割" + entry.splitDirs.size() + "件";
            detail.setText(entry.packageName + "\n"
                    + "バージョン " + entry.version + "  •  " + formatSize(entry.totalSize)
                    + "  •  " + kind + (entry.system ? "  •  システム" : ""));
            return row;
        }

        private class Holder {
            ImageView icon;
            TextView name;
            TextView detail;
        }
    }
}
