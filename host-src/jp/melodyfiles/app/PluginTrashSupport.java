package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.os.Environment;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Host integration for the trash category extension (separate jar,
 * id "trash"). The category itself is the existing trash folder
 * (.MelodyFilesTrash) opened through the normal folder surface, so
 * search, sort, selection, long press, glow and the slight-swipe
 * guard match the other categories. Moving a deleted file into the
 * trash is delegated to the plugin jar; when the plugin is OFF or
 * not added, deletion is permanent again and no category is shown.
 */
public final class PluginTrashSupport {
    private PluginTrashSupport() {}

    private static Object call(Object o, String name, Class<?>[] types, Object... args) {
        try {
            Method m = o.getClass().getDeclaredMethod(name, types);
            m.setAccessible(true);
            return m.invoke(o, args);
        } catch (Exception e) { return null; }
    }
    private static Object getField(Object o, String name) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        } catch (Exception e) { return null; }
    }
    private static void setField(Object o, String name, Object value) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.set(o, value);
        } catch (Exception ignored) {}
    }
    private static boolean underHomePanel(Activity a, View v) {
        Object home = getField(a, "homePanel");
        if (!(home instanceof View) || v == null) return false;
        View cur = v;
        while (cur != null) {
            if (cur == home) return true;
            Object parent = cur.getParent();
            cur = parent instanceof View ? (View) parent : null;
        }
        return false;
    }
    private static int dp(Activity a, int v) {
        Object r = call(a, "dp", new Class<?>[]{int.class}, v);
        return r instanceof Integer ? (Integer) r : v * 3;
    }
    private static TextView label(Activity a, String s, float size, int color) {
        Object r = call(a, "label",
                new Class<?>[]{String.class, float.class, int.class}, s, size, color);
        if (r instanceof TextView) return (TextView) r;
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        return t;
    }

    private static String[] pluginModule(Activity a) {
        Object modules = call(a, "buildExtModules", new Class<?>[0]);
        if (!(modules instanceof List)) return null;
        for (Object item : (List<?>) modules) {
            if (!(item instanceof String[])) continue;
            String[] m = (String[]) item;
            if (m.length >= 4 && "trash".equals(m[0]) && "plugin".equals(m[3])) {
                Object on = call(a, "extOn", new Class<?>[]{String.class}, "trash");
                return Boolean.TRUE.equals(on) ? m : null;
            }
        }
        return null;
    }

    public static boolean enabled(Activity a) {
        try { return pluginModule(a) != null; } catch (Throwable t) { return false; }
    }

    public static File trashDir(Activity a) {
        Object r = call(a, "trashRoot", new Class<?>[0]);
        File root = r instanceof File ? (File) r
                : Environment.getExternalStorageDirectory();
        return new File(root, ".MelodyFilesTrash");
    }

    private static boolean insideTrash(Activity a, File f) {
        if (f == null) return false;
        String dir = trashDir(a).getAbsolutePath();
        String path = f.getAbsolutePath();
        return path.equals(dir) || path.startsWith(dir + "/");
    }

    // Deletion while the extension is ON: the plugin jar moves the
    // file into the trash and records where it came from. If the
    // move fails the original file is kept and the reason is shown.
    public static boolean deleteToTrash(Activity a, File f) {
        try {
            String[] module = pluginModule(a);
            if (module == null) return false;
            Object cls = call(a, "loadPluginClass",
                    new Class<?>[]{String[].class}, (Object) module);
            if (!(cls instanceof Class)) throw new Exception("load");
            Method m = ((Class<?>) cls).getMethod("moveToTrash",
                    Activity.class, File.class);
            Object r = m.invoke(null, a, f);
            if (Boolean.TRUE.equals(r)) return true;
            Toast.makeText(a, "ゴミ箱へ移せませんでした。元のファイルは消していません",
                    Toast.LENGTH_LONG).show();
            return false;
        } catch (Throwable e) {
            Toast.makeText(a,
                    "ゴミ箱プラグインを使えませんでした。元のファイルは消していません。設定→拡張機能→「ファイルから追加」で Trashプラグインのjarを追加し直してください",
                    Toast.LENGTH_LONG).show();
            return false;
        }
    }

    public static void openCategory(final Activity a) {
        try {
            File dir = trashDir(a);
            if (!dir.exists()) dir.mkdirs();
            // Category entry point is the trash itself: back from
            // here goes straight home, with no root in between.
            setField(a, "homeEntryDir", dir);
            // Same forward navigation animation as entering any
            // other category (enterCategory sets this to 1).
            setField(a, "pendingNavAnim", Integer.valueOf(1));
            String[] module = pluginModule(a);
            if (module != null) {
                Object cls = call(a, "loadPluginClass",
                        new Class<?>[]{String[].class}, (Object) module);
                if (cls instanceof Class) {
                    try {
                        Method m = ((Class<?>) cls).getMethod("onOpenCategory",
                                Activity.class);
                        m.invoke(null, a);
                        return;
                    } catch (Throwable ignored) {}
                }
            }
            call(a, "openDir", new Class<?>[]{File.class}, dir);
            a.setTitle("ごみ箱");
        } catch (Throwable ignored) {}
    }

    private static long sizeOf(File f) {
        if (f == null || !f.exists()) return 0;
        if (f.isFile()) return f.length();
        long total = 0;
        File[] kids = f.listFiles();
        if (kids != null) for (File k : kids) total += sizeOf(k);
        return total;
    }
    private static String caption(Activity a) {
        File dir = trashDir(a);
        File[] kids = dir.exists() ? dir.listFiles() : null;
        int count = kids == null ? 0 : kids.length;
        long bytes = sizeOf(dir);
        String size;
        if (bytes >= 1024L * 1024 * 1024)
            size = String.format(Locale.US, "%.1f GB", bytes / 1073741824.0);
        else if (bytes >= 1024 * 1024)
            size = String.format(Locale.US, "%.1f MB", bytes / 1048576.0);
        else if (bytes >= 1024)
            size = String.format(Locale.US, "%.1f KB", bytes / 1024.0);
        else size = bytes + " B";
        return count + "件 ・ " + size;
    }

    // Home tile: cloned from the remote tile (same frame, padding,
    // background, icon/title/caption positions) and placed as the
    // third tile of the same row while the extension is ON. Removed
    // again when OFF or not added, so no other tile moves.
    public static void refreshHomeTile(final Activity a) {
        try {
            Object captions = getField(a, "tileCaptions");
            if (!(captions instanceof Map)) return;
            Map map = (Map) captions;
            Object existing = map.get("ごみ箱");
            boolean on = enabled(a);
            if (!on) {
                if (existing instanceof TextView) {
                    View tile = (View) ((TextView) existing).getParent();
                    if (tile != null && tile.getParent() instanceof ViewGroup) {
                        ((ViewGroup) tile.getParent()).removeView(tile);
                    }
                    map.remove("ごみ箱");
                }
                return;
            }
            if (existing instanceof TextView) {
                View tile = (View) ((TextView) existing).getParent();
                if (tile != null && underHomePanel(a, tile)) {
                    tile.setVisibility(View.VISIBLE);
                    ((TextView) existing).setText(caption(a));
                    return;
                }
                // The home panel was rebuilt and this tile is no
                // longer in it; drop the stale entry and re-add.
                map.remove("ごみ箱");
            }
            Object remoteCap = map.get("リモート");
            if (!(remoteCap instanceof TextView)) return;
            View remoteTile = (View) ((TextView) remoteCap).getParent();
            if (!(remoteTile instanceof LinearLayout)) return;
            LinearLayout src = (LinearLayout) remoteTile;
            if (!(src.getParent() instanceof LinearLayout)) return;
            LinearLayout row = (LinearLayout) src.getParent();

            LinearLayout tile = new LinearLayout(a);
            tile.setOrientation(LinearLayout.VERTICAL);
            tile.setGravity(src.getGravity());
            tile.setPadding(src.getPaddingLeft(), src.getPaddingTop(),
                    src.getPaddingRight(), src.getPaddingBottom());
            Drawable bg = src.getBackground();
            if (bg != null && bg.getConstantState() != null) {
                tile.setBackground(bg.getConstantState().newDrawable());
            }
            ImageView icon = new ImageView(a);
            int iconId = a.getResources().getIdentifier(
                    "ic_tile_trash", "drawable", a.getPackageName());
            if (iconId != 0) icon.setImageResource(iconId);
            tile.addView(icon, new LinearLayout.LayoutParams(dp(a, 42), dp(a, 42)));

            int titleColor = 0xFFFFFFFF;
            int capColor = 0xFFAAAAAA;
            if (src.getChildCount() > 1 && src.getChildAt(1) instanceof TextView)
                titleColor = ((TextView) src.getChildAt(1)).getCurrentTextColor();
            if (src.getChildCount() > 2 && src.getChildAt(2) instanceof TextView)
                capColor = ((TextView) src.getChildAt(2)).getCurrentTextColor();
            TextView title = label(a, "ごみ箱", 14f, titleColor);
            title.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            titleLp.topMargin = dp(a, 5);
            tile.addView(title, titleLp);
            TextView cap = label(a, caption(a), 10f, capColor);
            cap.setGravity(Gravity.CENTER);
            tile.addView(cap);
            map.put("ごみ箱", cap);

            tile.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { openCategory(a); }
            });
            // Same touch handling as the other home tiles (glow and
            // slight-swipe guard) through the host DrawerListener.
            try {
                Class<?> dl = Class.forName(
                        "jp.melodyfiles.app.MainActivity$DrawerListener");
                Constructor<?> c = dl.getDeclaredConstructor(
                        a.getClass(), int.class, int.class);
                c.setAccessible(true);
                Object touch = c.newInstance(a, -3, 0);
                if (touch instanceof View.OnTouchListener)
                    tile.setOnTouchListener((View.OnTouchListener) touch);
            } catch (Throwable ignored) {}

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.MATCH_PARENT, 1f);
            int m = dp(a, 3);
            lp.setMargins(m, m, m, m);
            tile.setLayoutParams(lp);
            row.addView(tile);
        } catch (Throwable ignored) {}
    }

    // Permanent-delete confirmation used while the extension is OFF
    // (and inside the trash itself): no move-to-trash wording.
    public static void showPermanentDelete(final Activity a, final File f) {
        try {
            AlertDialog.Builder b = new AlertDialog.Builder(a);
            b.setTitle("削除の確認");
            b.setMessage("「" + f.getName() + "」を完全に削除しますか？"
                    + (f.isDirectory() ? "\nフォルダ内のファイルも削除されます。" : ""));
            b.setPositiveButton("削除", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) {
                    call(a, "trashPubDelete", new Class<?>[]{File.class}, f);
                    call(a, "trashPubRefresh", new Class<?>[0]);
                    refreshHomeTile(a);
                }
            });
            b.setNegativeButton("キャンセル", null);
            AlertDialog dlg = b.create();
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
            dlg.show();
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
        } catch (Throwable ignored) {}
    }

    public static void showPermanentDeleteList(final Activity a, final List list) {
        try {
            AlertDialog.Builder b = new AlertDialog.Builder(a);
            b.setTitle("削除の確認");
            b.setMessage(list.size() + "件を完全に削除しますか？\nフォルダの場合は中身も削除されます。");
            b.setPositiveButton("削除", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) {
                    for (Object item : list) {
                        if (item instanceof File)
                            call(a, "trashPubDelete", new Class<?>[]{File.class}, item);
                    }
                    call(a, "trashPubExitSel", new Class<?>[0]);
                    call(a, "trashPubRefresh", new Class<?>[0]);
                    refreshHomeTile(a);
                }
            });
            b.setNegativeButton("キャンセル", null);
            AlertDialog dlg = b.create();
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
            dlg.show();
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
        } catch (Throwable ignored) {}
    }

    public static boolean usePermanentDialog(Activity a, File f) {
        return !enabled(a) || insideTrash(a, f);
    }

    private static void applyCenterAnim(Activity a, AlertDialog dlg) {
        try {
            int id = a.getResources().getIdentifier(
                    "MF_PopupCenterAnim", "style", a.getPackageName());
            if (id != 0 && dlg.getWindow() != null) {
                dlg.getWindow().setWindowAnimations(id);
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Drawer trash popup: title, item rows and the empty/close
     * buttons use the same row form as the other popups (44dp row,
     * 16dp side padding, text centred vertically in its row).
     * Reasserted after the generic dialog shaping so no earlier
     * padding or gravity survives.
     */
    public static void alignTrashDialog(Activity a, AlertDialog d) {
        try {
            float den = a.getResources().getDisplayMetrics().density;
            int row = Math.round(44f * den);
            int side = Math.round(16f * den);
            int id = a.getResources().getIdentifier(
                    "alertTitle", "id", "android");
            View t = d.findViewById(id);
            if (t instanceof TextView) {
                TextView tv = (TextView) t;
                tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
                tv.setIncludeFontPadding(false);
                tv.setPadding(side, 0, side, 0);
                tv.setHeight(row);
                tv.setMinimumHeight(row);
            }
            int[] which = {DialogInterface.BUTTON_POSITIVE,
                    DialogInterface.BUTTON_NEUTRAL,
                    DialogInterface.BUTTON_NEGATIVE};
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null) continue;
                b.setGravity(Gravity.CENTER);
                b.setIncludeFontPadding(false);
                b.setPadding(side, 0, side, 0);
                b.setMinimumHeight(row);
                if (b.getLayoutParams() != null) {
                    b.getLayoutParams().height = row;
                    b.requestLayout();
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
