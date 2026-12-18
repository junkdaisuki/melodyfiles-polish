package jp.melodyfiles.plugin.apkextractor;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.Outline;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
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
import android.view.ViewOutlineProvider;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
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
 *   public static void onExtract(Activity, String packageName)
 *       … アプリカテゴリで長押しされたアプリの吸い出し確認を直接開く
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
        return "インストール済みアプリのAPKを保存する。ONの行を押すと開く。アプリカテゴリの長押しでも吸い出せる。右のON/OFFで切り替え";
    }

    public static String onEnabled(Context ctx) {
        return "APK吸い出しが有効になりました。ONの行を押すか、アプリカテゴリでアプリを長押しすると使えます";
    }


    // ---- カラー・デザイン ----
    // ホスト Activity の darkMode / materialMode を第一に読む。
    // darkMode が読めない場合は端末の夜間モード判定へ、materialMode が読めない場合は現行デザインへ落とす。
    private static Boolean readBooleanField(Activity act, String name) {
        if (act == null) return null;
        try {
            Class<?> cls = act.getClass();
            while (cls != null) {
                try {
                    Field f = cls.getDeclaredField(name);
                    f.setAccessible(true);
                    return Boolean.valueOf(f.getBoolean(act));
                } catch (NoSuchFieldException e) {
                    cls = cls.getSuperclass();
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static boolean isDark(Activity act) {
        if (act == null) return false;
        Boolean dark = readBooleanField(act, "darkMode");
        if (dark != null) return dark.booleanValue();
        try {
            int night = act.getResources().getConfiguration().uiMode
                    & Configuration.UI_MODE_NIGHT_MASK;
            return night == Configuration.UI_MODE_NIGHT_YES;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean isMaterial(Activity act) {
        Boolean material = readBooleanField(act, "materialMode");
        return material != null && material.booleanValue();
    }

    private static class Palette {
        final boolean dark;
        final boolean material;
        final int bg;
        final int text;
        final int sub;
        final int hint;
        final int divider;
        final int accent;
        final int fieldBg;

        Palette(boolean dark, boolean material) {
            this.dark = dark;
            this.material = material;
            if (dark) {
                bg = 0xFF1F1F1F;
                text = 0xFFEEEEEE;
                sub = 0xFFB0B0B0;
                hint = 0xFF9E9E9E;
                divider = 0xFF3A3A3A;
                accent = 0xFF4DB6AC;
                fieldBg = 0xFF2B2B2B;
            } else {
                bg = 0xFFFFFFFF;
                text = 0xFF212121;
                sub = 0xFF616161;
                hint = 0xFF757575;
                divider = 0xFFDDDDDD;
                accent = 0xFF00796B;
                fieldBg = 0xFFF0F0F2;
            }
        }
    }

    private static Palette palette(Activity act) {
        return new Palette(isDark(act), isMaterial(act));
    }

    private static GradientDrawable roundedDrawable(int color, float radiusDp, float density) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setShape(GradientDrawable.RECTANGLE);
        drawable.setColor(color);
        drawable.setAlpha(255);
        drawable.setCornerRadius(radiusDp * density);
        return drawable;
    }

    private static RippleDrawable rippleDrawable(Palette pal, float radiusDp, float density) {
        int state = pal.dark ? 0x66FFFFFF : 0x66000000;
        GradientDrawable mask = roundedDrawable(0xFFFFFFFF, radiusDp, density);
        return new RippleDrawable(ColorStateList.valueOf(state), null, mask);
    }

    private static void styleProgressBar(ProgressBar bar, Palette pal) {
        try {
            ColorStateList tint = ColorStateList.valueOf(pal.accent);
            bar.setIndeterminateTintList(tint);
            bar.setProgressTintList(tint);
            bar.setProgressBackgroundTintList(ColorStateList.valueOf(pal.divider));
        } catch (Throwable ignored) {
        }
    }

    private static void styleSearchInput(EditText edit, Palette pal, float density) {
        edit.setTextColor(pal.text);
        edit.setHintTextColor(pal.hint);
        edit.setHighlightColor(pal.dark ? 0xFF33524E : 0xFFB2DFDB);
        try {
            if (pal.material) {
                GradientDrawable bg = roundedDrawable(pal.fieldBg, 28f, density);
                bg.setStroke(Math.max(1, dp(1, density)), pal.divider);
                edit.setBackground(bg);
                edit.setBackgroundTintList(null);
                int side = dp(16, density);
                int top = edit.getPaddingTop();
                int bottom = edit.getPaddingBottom();
                edit.setPadding(side, top, side, bottom);
                edit.setMinHeight(dp(48, density));
            } else {
                edit.setBackgroundTintList(ColorStateList.valueOf(pal.accent));
            }
        } catch (Throwable ignored) {
        }
    }

    private static void styleMaterialTitleAndMessage(AlertDialog dlg, Activity act, Palette pal) {
        if (!pal.material) return;
        float density = act.getResources().getDisplayMetrics().density;
        try {
            int titleId = act.getResources().getIdentifier("alertTitle", "id", "android");
            View titleView = titleId == 0 ? null : dlg.findViewById(titleId);
            if (titleView instanceof TextView) {
                TextView title = (TextView) titleView;
                title.setTextSize(18f);
                title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
                title.setPadding(dp(16, density), 0, dp(16, density), 0);
                title.setHeight(dp(44, density));
                title.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
                title.setIncludeFontPadding(false);
            }
        } catch (Throwable ignored) {
        }
        try {
            View messageView = dlg.findViewById(android.R.id.message);
            if (messageView instanceof TextView) {
                TextView message = (TextView) messageView;
                message.setTextSize(14f);
                message.setLineSpacing(0f, 1.25f);
                message.setPadding(dp(20, density), 0, dp(20, density), dp(8, density));
            }
        } catch (Throwable ignored) {
        }
    }

    // 表示済みダイアログ全体へ色と形を当てる。
    // Material では窓背景と decor の両方に角丸28dpの不透明な面を持たせ、内側の容器だけ透明にして角からはみ出させない。
    // decor を透明にすると窓背景まで上書きされて後ろが透けるため、decor の面は透明にしない。
    // 現行デザインでは四角い窓と面を守る。
    private static void styleDialog(AlertDialog dlg, Activity act) {
        if (dlg == null || act == null) return;
        Palette pal = palette(act);
        float density = act.getResources().getDisplayMetrics().density;
        try {
            if (dlg.getWindow() != null) {
                if (pal.material) {
                    dlg.getWindow().setBackgroundDrawable(roundedDrawable(pal.bg, 28f, density));
                } else {
                    dlg.getWindow().setBackgroundDrawable(new ColorDrawable(pal.bg));
                }
                View decor = dlg.getWindow().getDecorView();
                if (decor != null) {
                    if (pal.material) {
                        final float radius = 28f * density;
                        decor.setBackground(roundedDrawable(pal.bg, 28f, density));
                        decor.setOutlineProvider(new ViewOutlineProvider() {
                            @Override public void getOutline(View view, Outline outline) {
                                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), radius);
                            }
                        });
                        decor.setClipToOutline(true);
                        decor.setElevation(dp(6, density));
                        decor.invalidateOutline();
                    } else {
                        decor.setBackgroundColor(pal.bg);
                        decor.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
                        decor.setClipToOutline(false);
                        decor.setElevation(0f);
                    }
                    styleTree(decor, pal, density, true);
                }
            }
            styleMaterialTitleAndMessage(dlg, act, pal);
        } catch (Throwable ignored) {
        }
    }

    private static void styleTree(View view, Palette pal, float density, boolean isRoot) {
        if (view == null) return;
        try {
            if (view instanceof ListView) {
                ListView list = (ListView) view;
                list.setBackgroundColor(pal.material ? Color.TRANSPARENT : pal.bg);
                list.setCacheColorHint(pal.bg);
                list.setDivider(new ColorDrawable(pal.divider));
                list.setSelector(rippleDrawable(pal, pal.material ? 12f : 0f, density));
                list.setDrawSelectorOnTop(true);
                list.setClipToPadding(true);
                // 行の文字色は getView で毎回当てるため、行の中へは降りない
                return;
            }
            if (view instanceof CheckBox) {
                CheckBox check = (CheckBox) view;
                check.setTextColor(pal.text);
                check.setBackground(rippleDrawable(pal, pal.material ? 12f : 0f, density));
                try {
                    check.setButtonTintList(ColorStateList.valueOf(pal.accent));
                } catch (Throwable ignored) {
                }
                return;
            }
            if (view instanceof Button) {
                Button button = (Button) view;
                button.setTextColor(pal.accent);
                button.setBackground(rippleDrawable(pal, pal.material ? 20f : 0f, density));
                button.setAllCaps(!pal.material);
                button.setClipToOutline(false);
                return;
            }
            if (view instanceof EditText) {
                styleSearchInput((EditText) view, pal, density);
                return;
            }
            if (view instanceof ProgressBar) {
                styleProgressBar((ProgressBar) view, pal);
                return;
            }
            if (view instanceof TextView) {
                ((TextView) view).setTextColor(pal.text);
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup group = (ViewGroup) view;
                if (!isRoot) {
                    group.setBackgroundColor(pal.material ? Color.TRANSPARENT : pal.bg);
                }
                group.setClipChildren(true);
                group.setClipToPadding(true);
                for (int i = 0; i < group.getChildCount(); i++) {
                    styleTree(group.getChildAt(i), pal, density, false);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    public static void onExtract(Activity act, String packageName) {
        if (act == null || packageName == null || packageName.length() == 0) return;
        activity = act;
        if (extracting) {
            Toast.makeText(act, "吸い出し中です", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            PackageManager pm = act.getPackageManager();
            PackageInfo info = pm.getPackageInfo(packageName, 0);
            AppEntry entry = entryFrom(info, pm);
            if (entry == null) {
                Toast.makeText(act, "このアプリのAPKが見つかりません", Toast.LENGTH_LONG).show();
                return;
            }
            showConfirm(entry);
        } catch (Throwable t) {
            Toast.makeText(act, "APK吸い出しを開けませんでした: " + messageOf(t),
                    Toast.LENGTH_LONG).show();
        }
    }

    private static AppEntry entryFrom(PackageInfo info, PackageManager pm) {
        if (info == null || info.applicationInfo == null) return null;
        ApplicationInfo ai = info.applicationInfo;
        if (ai.sourceDir == null || ai.sourceDir.length() == 0) return null;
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
        return entry;
    }

    public static void onOpen(Activity act) {
        if (act == null) return;
        activity = act;
        if (dialog != null && dialog.isShowing()) return;

        float density = act.getResources().getDisplayMetrics().density;
        int pad = dp(16, density);
        int small = dp(8, density);

        Palette pal = palette(act);
        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, small, pad, 0);
        root.setBackgroundColor(pal.material ? Color.TRANSPARENT : pal.bg);

        searchInput = new EditText(act);
        searchInput.setHint("アプリ名・パッケージ名で検索");
        searchInput.setSingleLine(true);
        styleSearchInput(searchInput, pal, density);
        root.addView(searchInput, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        systemCheck = new CheckBox(act);
        systemCheck.setText("システムアプリも表示");
        systemCheck.setChecked(false);
        systemCheck.setTextColor(pal.text);
        try {
            systemCheck.setButtonTintList(ColorStateList.valueOf(pal.accent));
        } catch (Throwable ignored) {
        }
        root.addView(systemCheck, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        statusText = new TextView(act);
        statusText.setTextSize(13);
        statusText.setTextColor(pal.sub);
        statusText.setPadding(0, small / 2, 0, small / 2);
        root.addView(statusText, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        loadingBar = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        loadingBar.setIndeterminate(true);
        styleProgressBar(loadingBar, pal);
        root.addView(loadingBar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        adapter = new AppAdapter(act);
        listView = new ListView(act);
        listView.setAdapter(adapter);
        listView.setDividerHeight(Math.max(1, dp(1, density) / 2));
        listView.setDivider(new ColorDrawable(pal.divider));
        listView.setBackgroundColor(pal.material ? Color.TRANSPARENT : pal.bg);
        listView.setCacheColorHint(pal.bg);
        listView.setSelector(rippleDrawable(pal, pal.material ? 12f : 0f, density));
        listView.setDrawSelectorOnTop(true);
        listView.setClipToPadding(true);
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
        styleDialog(dialog, act);
        dialog.show();
        styleDialog(dialog, act);
        statusText.setTextColor(pal.sub);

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
                        AppEntry entry = entryFrom(info, pm);
                        if (entry != null) result.add(entry);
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

        AlertDialog confirm = new AlertDialog.Builder(activity)
                .setTitle("APKを吸い出す")
                .setMessage(message.toString())
                .setNegativeButton("キャンセル", null)
                .setPositiveButton("吸い出す", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        startExtract(entry);
                    }
                })
                .create();
        styleDialog(confirm, activity);
        confirm.show();
        styleDialog(confirm, activity);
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
        Palette pal = palette(activity);
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, dp(8, density), pad, 0);
        root.setBackgroundColor(pal.material ? Color.TRANSPARENT : pal.bg);
        final TextView progressText = new TextView(activity);
        progressText.setText("準備中…");
        progressText.setTextColor(pal.text);
        root.addView(progressText);
        final ProgressBar bar = new ProgressBar(activity, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(1000);
        bar.setProgress(0);
        styleProgressBar(bar, pal);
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
        styleDialog(progressDialog, activity);
        progressDialog.show();
        styleDialog(progressDialog, activity);
        progressText.setTextColor(pal.text);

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
                            AlertDialog done = new AlertDialog.Builder(activity)
                                    .setTitle("吸い出し完了")
                                    .setMessage("保存先:\n" + doneFile.getAbsolutePath())
                                    .setPositiveButton("閉じる", null)
                                    .create();
                            styleDialog(done, activity);
                            done.show();
                            styleDialog(done, activity);
                        } else {
                            String reason = doneError == null ? "不明なエラー" : doneError;
                            if (Build.VERSION.SDK_INT >= 30 && !Environment.isExternalStorageManager()) {
                                reason += "\n\n保存先へ書けない場合は、MelodyFiles の全ファイルアクセス許可を確認してください。";
                            }
                            AlertDialog failed = new AlertDialog.Builder(activity)
                                    .setTitle(cancelled ? "キャンセルしました" : "吸い出しに失敗しました")
                                    .setMessage(reason)
                                    .setPositiveButton("閉じる", null)
                                    .create();
                            styleDialog(failed, activity);
                            failed.show();
                            styleDialog(failed, activity);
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

            Palette pal = palette(act);
            row.setBackgroundColor(Color.TRANSPARENT);
            name.setTextColor(pal.text);
            detail.setTextColor(pal.sub);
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
