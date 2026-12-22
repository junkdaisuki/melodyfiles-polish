package jp.melodyfiles.plugin.trash;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;

/**
 * ゴミ箱プラグイン（MelodyFiles 拡張機能、別jar）。
 *
 * ホスト側の約束事（DexClassLoader で読み、リフレクションで呼ぶ）:
 *   public static String pluginName()
 *   public static String pluginDesc()
 *   public static String onEnabled(Context)
 *       … 有効化だけ。画面は開かない
 *   public static boolean moveToTrash(Activity, File)
 *       … 削除されたファイルをゴミ箱へ移し、元の場所を記録する
 *   public static void onOpenCategory(Activity)
 *       … ホームのゴミ箱カテゴリを開く
 *
 * 保存先と元の場所の記録は本体の既存ゴミ箱と同じ
 * （内部ストレージ直下 .MelodyFilesTrash、SharedPreferences
 * trash_meta）で、左メニューの「ごみ箱」と同じ中身を扱う。
 * 同名がある場合は「名前 (1)」の形で避け、上書きしない。
 * 移せない場合は元のファイルを消さず false を返す。
 */
public class TrashPlugin {

    public static String pluginName() {
        return "ゴミ箱";
    }

    public static String pluginDesc() {
        return "ONにすると、削除したファイルがゴミ箱へ移り、ホームにゴミ箱カテゴリが出る";
    }

    public static String onEnabled(Context ctx) {
        try {
            File dir = trashDir(ctx);
            if (!dir.exists()) dir.mkdirs();
        } catch (Throwable ignored) {}
        return "ゴミ箱が有効になりました。削除したファイルはゴミ箱へ移ります";
    }

    private static File trashRoot(Context ctx) {
        try {
            Method m = ctx.getClass().getDeclaredMethod("trashRoot");
            m.setAccessible(true);
            Object r = m.invoke(ctx);
            if (r instanceof File) return (File) r;
        } catch (Throwable ignored) {}
        return Environment.getExternalStorageDirectory();
    }

    private static File trashDir(Context ctx) {
        return new File(trashRoot(ctx), ".MelodyFilesTrash");
    }

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getSharedPreferences("trash_meta", Context.MODE_PRIVATE);
    }

    private static File unique(File dir, String name) {
        File dst = new File(dir, name);
        if (!dst.exists()) return dst;
        String base = name;
        String ext = "";
        int dot = name.lastIndexOf('.');
        if (dot > 0) {
            base = name.substring(0, dot);
            ext = name.substring(dot);
        }
        for (int i = 1; ; i++) {
            dst = new File(dir, base + " (" + i + ")" + ext);
            if (!dst.exists()) return dst;
        }
    }

    private static boolean copy(File src, File dst) {
        try {
            if (src.isDirectory()) {
                if (!dst.exists() && !dst.mkdirs()) return false;
                File[] kids = src.listFiles();
                if (kids != null) {
                    for (File k : kids) {
                        if (!copy(k, new File(dst, k.getName()))) return false;
                    }
                }
                return true;
            }
            InputStream in = new FileInputStream(src);
            try {
                OutputStream out = new FileOutputStream(dst);
                try {
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                    out.flush();
                } finally { out.close(); }
            } finally { in.close(); }
            dst.setLastModified(src.lastModified());
            return true;
        } catch (Throwable e) {
            return false;
        }
    }

    private static boolean deleteTree(File f) {
        if (f == null || !f.exists()) return true;
        if (f.isDirectory()) {
            File[] kids = f.listFiles();
            if (kids != null) for (File k : kids) deleteTree(k);
        }
        return f.delete();
    }

    private static boolean move(File src, File dst) {
        if (src.renameTo(dst)) return true;
        if (!copy(src, dst)) {
            deleteTree(dst);
            return false;
        }
        return deleteTree(src);
    }

    public static boolean moveToTrash(Activity a, File f) {
        try {
            if (f == null || !f.exists()) return false;
            File dir = trashDir(a);
            String dirPath = dir.getAbsolutePath();
            String path = f.getAbsolutePath();
            if (path.equals(dirPath) || path.startsWith(dirPath + "/")) {
                return deleteTree(f);
            }
            if (!dir.exists() && !dir.mkdirs()) return false;
            File dst = unique(dir, f.getName());
            String original = f.getParentFile() == null ? ""
                    : f.getParentFile().getAbsolutePath();
            if (!move(f, dst)) return false;
            prefs(a).edit().putString(dst.getName(), original).apply();
            return true;
        } catch (Throwable e) {
            return false;
        }
    }

    public static boolean restore(Activity a, String name) {
        try {
            File src = new File(trashDir(a), name);
            if (!src.exists()) return false;
            String original = prefs(a).getString(name, "");
            File parent = original == null || original.length() == 0
                    ? trashRoot(a) : new File(original);
            if (!parent.exists()) parent.mkdirs();
            File dst = unique(parent, name);
            if (!move(src, dst)) return false;
            prefs(a).edit().remove(name).apply();
            return true;
        } catch (Throwable e) {
            return false;
        }
    }

    public static boolean purge(Activity a, String name) {
        try {
            boolean ok = deleteTree(new File(trashDir(a), name));
            if (ok) prefs(a).edit().remove(name).apply();
            return ok;
        } catch (Throwable e) {
            return false;
        }
    }

    public static boolean emptyTrash(Activity a) {
        try {
            File dir = trashDir(a);
            File[] kids = dir.exists() ? dir.listFiles() : null;
            boolean ok = true;
            if (kids != null) {
                for (File k : kids) {
                    if (!deleteTree(k)) ok = false;
                    prefs(a).edit().remove(k.getName()).apply();
                }
            }
            return ok;
        } catch (Throwable e) {
            return false;
        }
    }

    public static void onOpenCategory(Activity a) {
        try {
            File dir = trashDir(a);
            if (!dir.exists()) dir.mkdirs();
            Method m = a.getClass().getDeclaredMethod("openDir", File.class);
            m.setAccessible(true);
            m.invoke(a, dir);
            a.setTitle("ごみ箱");
        } catch (Throwable e) {
            Toast.makeText(a, "ゴミ箱を開けませんでした", Toast.LENGTH_LONG).show();
        }
    }
}
