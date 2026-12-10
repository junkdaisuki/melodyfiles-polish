package jp.melodyfiles.plugin.mangapdf;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.provider.OpenableColumns;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * MangaPDF プラグイン（MelodyFiles 拡張機能）。
 *
 * 単体アプリ MangaPDF v1.4（jp.mangapdf）の変換処理を、MelodyFiles の
 * プラグイン規約に合わせて移植したもの。単体アプリ側は変更していない。
 *
 * ホスト側の約束事（DexClassLoader で読み、リフレクションで呼ぶ）:
 *   public static String pluginName()                    … 一覧に出す名前
 *   public static String pluginDesc()                    … 一覧に出す説明
 *   public static String onEnabled(Context)              … ON にした時の文
 *   public static void onOpen(Activity)                  … 「開く」/メニューから開く
 *   public static boolean onActivityResult(Activity,int,int,Intent)
 *       … 保存先フォルダ選択の結果を受け取る。処理したら true。
 *
 * プラグインファイルは classes.dex と plugin.json をルートに含む jar。
 * plugin.json: {"id":"mangapdf","name":"MangaPDF（PDF化）","desc":"...",
 *               "entry":"jp.melodyfiles.plugin.mangapdf.MangaPdfPlugin"}
 */
public class MangaPdfPlugin {

    private static final int REQ_PICK_FOLDER = 0x4D50; // 'MP'
    private static final String PREFS = "mangapdf_plugin";
    private static final String UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36";
    private static final Pattern MO_ID = Pattern.compile("(mo\\d{5,})");
    private static final Pattern GALLERY = Pattern.compile("(https://[a-z0-9.-]+/galleries/(\\d+)/(\\d+)\\.webp)");

    // UI と実行状態は静的に持ち、画面を開き直しても変換が続く形にする。
    private static Activity activity;
    private static AlertDialog dialog;
    private static EditText urlInput;
    private static TextView statusText;
    private static TextView logText;
    private static TextView destText;
    private static ProgressBar bar;
    private static Button startBtn;
    private static Button stopBtn;
    private static ScrollView logScroll;
    private static String saveTreeUriStr = null;
    private static String lastSaveDesc = "";
    private static volatile boolean cancelled = false;
    private static volatile boolean running = false;
    private static final Handler ui = new Handler(Looper.getMainLooper());

    public static String pluginName() {
        return "MangaPDF（PDF化）";
    }

    public static String pluginDesc() {
        return "momon-ga の作品URLからPDFを作る。⋮メニューか「開く」から使う";
    }

    public static String onEnabled(Context ctx) {
        return "MangaPDFが有効になりました。⋮メニューか拡張機能の「開く」から使えます";
    }

    public static void onOpen(Activity act) {
        activity = act;
        if (dialog != null && dialog.isShowing()) return;
        saveTreeUriStr = act.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString("treeUri", null);

        float density = act.getResources().getDisplayMetrics().density;
        int pad = (int) (16 * density);

        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, pad / 2, pad, 0);

        TextView desc = new TextView(act);
        desc.setText("momon-ga の作品ページURLを貼る。複数をまとめて貼っても全部拾う。終わると保存先フォルダにPDFが入る。");
        root.addView(desc);

        urlInput = new EditText(act);
        urlInput.setHint("https://momon-ga.com/fanzine/mo0000000/");
        urlInput.setMinLines(3);
        urlInput.setMaxLines(6);
        root.addView(urlInput);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        startBtn = new Button(act);
        startBtn.setText("開始");
        stopBtn = new Button(act);
        stopBtn.setText("停止");
        stopBtn.setEnabled(running);
        startBtn.setEnabled(!running);
        row.addView(startBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        row.addView(stopBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        root.addView(row);

        destText = new TextView(act);
        root.addView(destText);
        LinearLayout drow = new LinearLayout(act);
        drow.setOrientation(LinearLayout.HORIZONTAL);
        Button pickBtn = new Button(act);
        pickBtn.setText("保存先を選ぶ");
        Button resetBtn = new Button(act);
        resetBtn.setText("標準に戻す");
        drow.addView(pickBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        drow.addView(resetBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        root.addView(drow);
        pickBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { pickFolder(); }
        });
        resetBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                saveTreeUriStr = null;
                if (activity != null) {
                    activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                            .edit().remove("treeUri").apply();
                }
                updateDestLabel();
            }
        });
        updateDestLabel();

        bar = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(1000);
        bar.setProgress(0);
        root.addView(bar);

        statusText = new TextView(act);
        statusText.setText(running ? "変換中" : "待機中");
        root.addView(statusText);

        logScroll = new ScrollView(act);
        logText = new TextView(act);
        logText.setTextSize(12);
        logScroll.addView(logText);
        root.addView(logScroll, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, (int) (160 * density)));

        startBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { startWork(); }
        });
        stopBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { cancelled = true; setStatus("停止中…"); }
        });

        dialog = new AlertDialog.Builder(act)
                .setTitle("MangaPDF（PDF化）")
                .setView(root)
                .setNegativeButton("閉じる", null)
                .create();
        dialog.show();
    }

    public static boolean onActivityResult(Activity act, int requestCode, int resultCode, Intent data) {
        if (requestCode != REQ_PICK_FOLDER) return false;
        activity = act;
        if (resultCode == Activity.RESULT_OK && data != null && data.getData() != null) {
            Uri treeUri = data.getData();
            try {
                act.getContentResolver().takePersistableUriPermission(treeUri,
                        Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
            } catch (Exception ignored) { }
            saveTreeUriStr = treeUri.toString();
            act.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putString("treeUri", saveTreeUriStr).apply();
            updateDestLabel();
        }
        return true;
    }

    private static void updateDestLabel() {
        if (destText == null) return;
        if (saveTreeUriStr == null) {
            destText.setText("保存先： 標準（Download）");
        } else {
            String id = "";
            try {
                id = DocumentsContract.getTreeDocumentId(Uri.parse(saveTreeUriStr));
            } catch (Exception ignored) { }
            destText.setText("保存先： " + id);
        }
    }

    private static void pickFolder() {
        if (activity == null) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
                | Intent.FLAG_GRANT_WRITE_URI_PERMISSION
                | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
        activity.startActivityForResult(intent, REQ_PICK_FOLDER);
    }

    private static void setStatus(final String s) {
        ui.post(new Runnable() {
            @Override public void run() { if (statusText != null) statusText.setText(s); }
        });
    }

    private static void setBar(final int permille) {
        ui.post(new Runnable() {
            @Override public void run() { if (bar != null) bar.setProgress(permille); }
        });
    }

    private static void log(final String s) {
        ui.post(new Runnable() {
            @Override public void run() {
                if (logText == null) return;
                logText.append(s + "\n");
                if (logScroll != null) {
                    logScroll.post(new Runnable() {
                        @Override public void run() { logScroll.fullScroll(View.FOCUS_DOWN); }
                    });
                }
            }
        });
    }

    private static void startWork() {
        if (running || urlInput == null) return;
        String raw = urlInput.getText().toString();
        final List<String> urls = new ArrayList<String>();
        // Take every URL in the pasted text, however it is separated
        // (newlines, spaces, or mixed with other text), in order, deduped.
        Matcher m = Pattern.compile("https?://\\S+").matcher(raw);
        while (m.find()) {
            String u = m.group().replaceAll("[)\\]、。]+$", "");
            if (!urls.contains(u)) urls.add(u);
        }
        if (urls.isEmpty()) {
            setStatus("URLが無い");
            return;
        }
        cancelled = false;
        running = true;
        startBtn.setEnabled(false);
        stopBtn.setEnabled(true);
        if (activity != null) {
            activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        }
        new Thread(new Runnable() {
            @Override public void run() {
                int done = 0, failed = 0;
                for (int i = 0; i < urls.size(); i++) {
                    if (cancelled) { log("停止した"); break; }
                    String u = urls.get(i);
                    String moid = moidOf(u);
                    setStatus("作品 " + (i + 1) + "/" + urls.size() + " : " + moid);
                    try {
                        int pages = processWork(u, moid, i, urls.size());
                        log("完了 " + moid + " (" + pages + "ページ) 保存先 " + lastSaveDesc);
                        done++;
                    } catch (Exception e) {
                        log("失敗 " + moid + " : " + e.getMessage());
                        failed++;
                    }
                }
                setBar(0);
                setStatus("終了。完了 " + done + "件 / 失敗 " + failed + "件");
                ui.post(new Runnable() {
                    @Override public void run() {
                        if (startBtn != null) startBtn.setEnabled(true);
                        if (stopBtn != null) stopBtn.setEnabled(false);
                        if (activity != null) {
                            activity.getWindow().clearFlags(
                                    WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                        }
                    }
                });
                running = false;
            }
        }).start();
    }

    private static String moidOf(String url) {
        Matcher m = MO_ID.matcher(url);
        return m.find() ? m.group(1) : "work";
    }

    private static byte[] fetch(String urlStr, boolean binary) throws Exception {
        Exception last = null;
        for (int attempt = 0; attempt < 4; attempt++) {
            try {
                HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
                c.setRequestProperty("User-Agent", UA);
                c.setConnectTimeout(30000);
                c.setReadTimeout(60000);
                c.setInstanceFollowRedirects(true);
                int code = c.getResponseCode();
                if (code != 200) throw new Exception("HTTP " + code);
                InputStream in = new BufferedInputStream(c.getInputStream());
                ByteArrayOutputStream out = new ByteArrayOutputStream();
                byte[] buf = new byte[65536];
                int r;
                while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
                in.close();
                byte[] data = out.toByteArray();
                if (binary && data.length >= 12 && data[0] == 'R' && data[1] == 'I'
                        && data[2] == 'F' && data[3] == 'F') {
                    int riff = (data[4] & 0xff) | ((data[5] & 0xff) << 8)
                            | ((data[6] & 0xff) << 16) | ((data[7] & 0xff) << 24);
                    if (data.length != riff + 8) throw new Exception("画像が途中で切れた");
                }
                return data;
            } catch (Exception e) {
                last = e;
                Thread.sleep(2000L * (attempt + 1));
            }
        }
        throw last;
    }

    private static String fetchPage(String urlStr) throws Exception {
        // Try momon-ga.la first; if a page returns 200 but holds no gallery
        // images, try the other host instead of failing outright.
        List<String> candidates = new ArrayList<String>();
        if (urlStr.contains("momon-ga.com")) {
            candidates.add(urlStr.replace("momon-ga.com", "momon-ga.la"));
            candidates.add(urlStr);
        } else if (urlStr.contains("momon-ga.la")) {
            candidates.add(urlStr);
            candidates.add(urlStr.replace("momon-ga.la", "momon-ga.com"));
        } else {
            candidates.add(urlStr);
        }
        Exception last = null;
        String firstHtml = null;
        for (String cand : candidates) {
            try {
                String html = new String(fetch(cand, false), "UTF-8");
                if (firstHtml == null) firstHtml = html;
                if (html.contains("/galleries/")) return html;
            } catch (Exception e) {
                last = e;
            }
        }
        if (firstHtml != null) return firstHtml;
        throw last;
    }

    // returns page count
    private static int processWork(String url, String moid, int idx, int total) throws Exception {
        String html = fetchPage(url);
        Matcher m = GALLERY.matcher(html);
        Map<String, Integer> counts = new HashMap<String, Integer>();
        Map<String, String> baseOf = new HashMap<String, String>();
        Map<String, TreeSet<Integer>> pagesOf = new HashMap<String, TreeSet<Integer>>();
        while (m.find()) {
            String full = m.group(1);
            String gid = m.group(2);
            int n = Integer.parseInt(m.group(3));
            counts.put(gid, counts.containsKey(gid) ? counts.get(gid) + 1 : 1);
            if (!baseOf.containsKey(gid)) {
                baseOf.put(gid, full.substring(0, full.length() - m.group(3).length() - 5));
                pagesOf.put(gid, new TreeSet<Integer>());
            }
            pagesOf.get(gid).add(n);
        }
        if (counts.isEmpty()) throw new Exception("画像が見つからない");
        String gid = null;
        int best = -1;
        for (Map.Entry<String, Integer> e : counts.entrySet()) {
            if (e.getValue() > best) { best = e.getValue(); gid = e.getKey(); }
        }
        List<Integer> pages = new ArrayList<Integer>(pagesOf.get(gid));
        String base = baseOf.get(gid);
        log(moid + " : " + pages.size() + "ページ");

        File tmp = new File(activity.getCacheDir(), moid + ".pdf");
        PdfWriter pdf = new PdfWriter(new FileOutputStream(tmp));
        int okPages = 0;
        int errPages = 0;
        try {
            pdf.begin();
            for (int i = 0; i < pages.size(); i++) {
                if (cancelled) throw new Exception("停止された");
                int n = pages.get(i);
                setStatus("作品 " + (idx + 1) + "/" + total + " : " + moid
                        + " ページ " + (i + 1) + "/" + pages.size());
                setBar((int) (1000L * (i + 1) / pages.size()));
                try {
                    byte[] webp = fetch(base + n + ".webp", true);
                    Bitmap bmp = BitmapFactory.decodeByteArray(webp, 0, webp.length);
                    if (bmp == null) throw new Exception("decode失敗");
                    ByteArrayOutputStream jpg = new ByteArrayOutputStream();
                    bmp.compress(Bitmap.CompressFormat.JPEG, 88, jpg);
                    pdf.addPage(jpg.toByteArray(), bmp.getWidth(), bmp.getHeight());
                    bmp.recycle();
                    okPages++;
                } catch (Exception e) {
                    if (cancelled) throw e;
                    errPages++;
                    log(moid + " ページ" + n + " を取得できなかった");
                }
            }
            pdf.finish();
        } finally {
            pdf.closeQuietly();
        }
        if (okPages == 0) {
            tmp.delete();
            throw new Exception("全ページ失敗");
        }
        String name = "doujin-images-" + moid + ".pdf";
        saveToDownloads(tmp, name);
        tmp.delete();
        if (errPages > 0) log(moid + " : " + errPages + "ページ欠け");
        return okPages;
    }

    private static void saveToDownloads(File src, String name) throws Exception {
        long expect = src.length();
        if (saveTreeUriStr != null) {
            // User-chosen folder via the Storage Access Framework.
            ContentResolver cr = activity.getContentResolver();
            Uri treeUri = Uri.parse(saveTreeUriStr);
            Uri parent = DocumentsContract.buildDocumentUriUsingTree(
                    treeUri, DocumentsContract.getTreeDocumentId(treeUri));
            Uri doc = DocumentsContract.createDocument(cr, parent, "application/pdf", name);
            if (doc == null) throw new Exception("保存先にファイルを作れない");
            OutputStream out = cr.openOutputStream(doc);
            copyFile(src, out);
            out.close();
            String shown = name;
            long stored = -1;
            Cursor c = cr.query(doc, new String[]{
                    OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE}, null, null, null);
            if (c != null) {
                if (c.moveToFirst()) {
                    shown = c.getString(0);
                    stored = c.getLong(1);
                }
                c.close();
            }
            if (stored != expect) throw new Exception("保存の確認が取れない");
            String folder = DocumentsContract.getTreeDocumentId(treeUri);
            lastSaveDesc = folder + "/" + shown + " (" + (stored / 1024) + " KB)";
            return;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver cr = activity.getContentResolver();
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.Downloads.DISPLAY_NAME, name);
            cv.put(MediaStore.Downloads.MIME_TYPE, "application/pdf");
            cv.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
            cv.put(MediaStore.Downloads.IS_PENDING, 1);
            Uri uri = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) throw new Exception("保存先を作れない");
            OutputStream out = cr.openOutputStream(uri);
            copyFile(src, out);
            out.close();
            ContentValues pub = new ContentValues();
            pub.put(MediaStore.Downloads.IS_PENDING, 0);
            cr.update(uri, pub, null, null);
            // Read the entry back: confirm it is really in Downloads with the
            // right size, and learn the final display name.
            String shown = name;
            long stored = -1;
            Cursor c = cr.query(uri, new String[]{
                    MediaStore.Downloads.DISPLAY_NAME, MediaStore.Downloads.SIZE}, null, null, null);
            if (c != null) {
                if (c.moveToFirst()) {
                    shown = c.getString(0);
                    stored = c.getLong(1);
                }
                c.close();
            }
            if (stored != expect) throw new Exception("保存の確認が取れない");
            lastSaveDesc = "内部ストレージ/Download/" + shown + " (" + (stored / 1024) + " KB)";
        } else {
            File dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (!dir.exists()) dir.mkdirs();
            File dst = new File(dir, name);
            int k = 2;
            while (dst.exists()) {
                dst = new File(dir, name.replace(".pdf", "-" + k + ".pdf"));
                k++;
            }
            OutputStream out = new FileOutputStream(dst);
            copyFile(src, out);
            out.close();
            if (dst.length() != expect) throw new Exception("保存の確認が取れない");
            lastSaveDesc = dst.getAbsolutePath() + " (" + (dst.length() / 1024) + " KB)";
        }
    }

    private static void copyFile(File src, OutputStream out) throws Exception {
        InputStream in = new FileInputStream(src);
        byte[] buf = new byte[65536];
        int r;
        while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
        in.close();
    }

    // Minimal streaming PDF writer: one JPEG per page, constant memory.
    static class PdfWriter {
        private final OutputStream out;
        private long pos = 0;
        private final List<Long> offsets = new ArrayList<Long>();
        private final List<Integer> pageObjs = new ArrayList<Integer>();
        private int nextObj = 3; // 1=Catalog, 2=Pages

        PdfWriter(OutputStream out) { this.out = out; }

        private void write(byte[] b) throws Exception {
            out.write(b);
            pos += b.length;
        }

        private void writeStr(String s) throws Exception { write(s.getBytes("US-ASCII")); }

        void begin() throws Exception {
            writeStr("%PDF-1.4\n");
            offsets.add(0L); // obj 0 unused
            offsets.add(-1L); // obj 1 placeholder
            offsets.add(-1L); // obj 2 placeholder
        }

        void addPage(byte[] jpeg, int w, int h) throws Exception {
            int pageObj = nextObj++;
            int contentObj = nextObj++;
            int imageObj = nextObj++;
            pageObjs.add(pageObj);

            while (offsets.size() <= imageObj) offsets.add(-1L);

            offsets.set(pageObj, pos);
            writeStr(pageObj + " 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 "
                    + w + " " + h + "] /Resources << /XObject << /Im0 " + imageObj
                    + " 0 R >> >> /Contents " + contentObj + " 0 R >>\nendobj\n");

            String content = "q\n" + w + " 0 0 " + h + " 0 0 cm\n/Im0 Do\nQ\n";
            offsets.set(contentObj, pos);
            writeStr(contentObj + " 0 obj\n<< /Length " + content.length() + " >>\nstream\n"
                    + content + "endstream\nendobj\n");

            offsets.set(imageObj, pos);
            writeStr(imageObj + " 0 obj\n<< /Type /XObject /Subtype /Image /Width " + w
                    + " /Height " + h + " /ColorSpace /DeviceRGB /BitsPerComponent 8 "
                    + "/Filter /DCTDecode /Length " + jpeg.length + " >>\nstream\n");
            write(jpeg);
            writeStr("\nendstream\nendobj\n");
        }

        void finish() throws Exception {
            StringBuilder kids = new StringBuilder();
            for (int p : pageObjs) kids.append(p).append(" 0 R ");
            offsets.set(2, pos);
            writeStr("2 0 obj\n<< /Type /Pages /Kids [" + kids.toString().trim()
                    + "] /Count " + pageObjs.size() + " >>\nendobj\n");
            offsets.set(1, pos);
            writeStr("1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n");

            long xrefPos = pos;
            int total = nextObj;
            StringBuilder xref = new StringBuilder();
            xref.append("xref\n0 ").append(total).append("\n");
            xref.append("0000000000 65535 f \n");
            for (int i = 1; i < total; i++) {
                xref.append(String.format(Locale.US, "%010d 00000 n \n", offsets.get(i)));
            }
            xref.append("trailer\n<< /Size ").append(total)
                    .append(" /Root 1 0 R >>\nstartxref\n").append(xrefPos).append("\n%%EOF\n");
            writeStr(xref.toString());
            out.flush();
        }

        void closeQuietly() {
            try { out.close(); } catch (Exception ignored) { }
        }
    }
}
