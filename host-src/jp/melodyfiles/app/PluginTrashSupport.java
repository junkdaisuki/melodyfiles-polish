package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Environment;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Built-in trash category. The category itself is the existing
 * trash folder (.MelodyFilesTrash) opened through the normal
 * folder surface, so search, sort, selection, long press, glow
 * and the slight-swipe guard match the other categories. Deleted
 * files move into the trash here in the host; no plugin jar is
 * involved, and a previously added trash plugin is filtered out
 * of the extension list so nothing is doubled.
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

    // Built-in: always available, with or without any plugin jar.
    public static boolean enabled(Activity a) {
        return true;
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

    private static boolean copyTree(File src, File dst) {
        try {
            if (src.isDirectory()) {
                if (!dst.exists() && !dst.mkdirs()) return false;
                File[] kids = src.listFiles();
                if (kids != null) {
                    for (File k : kids) {
                        if (!copyTree(k, new File(dst, k.getName()))) return false;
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

    private static boolean moveTree(File src, File dst) {
        if (src.renameTo(dst)) return true;
        if (!copyTree(src, dst)) {
            deleteTree(dst);
            return false;
        }
        return deleteTree(src);
    }

    // Deletion: move into the trash and record where it came from
    // (same .MelodyFilesTrash and trash_meta records the drawer
    // popup restores from). Same names are kept side by side with
    // a suffix, folders keep their contents, and if the move fails
    // the original file is kept and the reason is shown. Deleting
    // inside the trash itself is permanent.
    public static boolean deleteToTrash(Activity a, File f) {
        try {
            return deleteToTrashInner(a, f);
        } catch (Throwable e) {
            Toast.makeText(a, "ゴミ箱へ移せませんでした。元のファイルは消していません",
                    Toast.LENGTH_LONG).show();
            return false;
        }
    }

    private static boolean deleteToTrashInner(Activity a, File f) throws Exception {
            if (f == null || !f.exists()) return false;
            if (insideTrash(a, f)) {
                boolean gone = deleteTree(f);
                return gone;
            }
            File dir = trashDir(a);
            if (!dir.exists() && !dir.mkdirs()) throw new Exception("mkdirs");
            File dst = unique(dir, f.getName());
            String original = f.getParentFile() == null ? ""
                    : f.getParentFile().getAbsolutePath();
            if (!moveTree(f, dst)) throw new Exception("move");
            SharedPreferences prefs =
                    a.getSharedPreferences("trash_meta", Context.MODE_PRIVATE);
            prefs.edit().putString(dst.getName(), original).apply();
            return true;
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
    // background, icon/title/caption positions) and placed at the
    // left end of the bottom row (trash, PC access, remote).
    // Always shown (built-in).
    public static void refreshHomeTile(final Activity a) {
        try {
            Object captions = getField(a, "tileCaptions");
            if (!(captions instanceof Map)) return;
            Map map = (Map) captions;
            Object existing = map.get("ごみ箱");
            if (existing instanceof TextView) {
                View tile = (View) ((TextView) existing).getParent();
                if (tile != null && underHomePanel(a, tile)) {
                    tile.setVisibility(View.VISIBLE);
                    ((TextView) existing).setText(caption(a));
                    // Keep it at the left end of the bottom row.
                    if (tile.getParent() instanceof LinearLayout) {
                        LinearLayout row = (LinearLayout) tile.getParent();
                        if (row.indexOfChild(tile) != 0) {
                            row.removeView(tile);
                            row.addView(tile, 0);
                        }
                    }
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
            row.addView(tile, 0);
        } catch (Throwable ignored) {}
    }

    // Permanent-delete confirmation used inside the trash itself:
    // no move-to-trash wording.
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
            dlg.show();
            // Same shaping as the normal delete confirmation:
            // dialog shape (center animation, dividers, button
            // frames) and dark frame, in the same order.
            call(a, "trashPubShape", new Class<?>[]{AlertDialog.class}, dlg);
            call(a, "applyDarkDialogFrame",
                    new Class<?>[]{AlertDialog.class}, dlg);
            alignTrashDialog(a, dlg);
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
            dlg.show();
            // Same shaping as the normal delete confirmation:
            // dialog shape (center animation, dividers, button
            // frames) and dark frame, in the same order.
            call(a, "trashPubShape", new Class<?>[]{AlertDialog.class}, dlg);
            call(a, "applyDarkDialogFrame",
                    new Class<?>[]{AlertDialog.class}, dlg);
            alignTrashDialog(a, dlg);
        } catch (Throwable ignored) {}
    }

    public static boolean usePermanentDialog(Activity a, File f) {
        return insideTrash(a, f);
    }

    /**
     * Drawer trash popup: title, item rows and the empty/close
     * buttons use the same row form as the other popups (44dp row,
     * 16dp side padding, text centred vertically in its row).
     * Reasserted after the generic dialog shaping so no earlier
     * padding or gravity survives.
     */
    // Item rows carry name / size / original place on separate
    // lines. Give each row the height its lines need, with the
    // text block centred vertically, in every design mode (the
    // material row listener alone left the size line cut by the
    // divider in the current design).
    // Empty trash and the delete confirmations use a message
    // instead of the item list. Give it the height its lines
    // need (one line the same 44dp row as the title and
    // buttons), text centred vertically with equal top/bottom
    // margins, and size its scrolling parent to that row so no
    // blank band is left below the text pushing the buttons
    // down.
    // Lines the message actually occupies once wrapping is
    // counted, not only its newline count. A connection
    // failure message with a diagnostic line wraps past its
    // newline count; sizing by newlines alone pinned it to a
    // two-line height, so the diagnostic line overlapped the
    // button divider and the buttons were cut off below.
    private static int wrappedLines(Activity a, AlertDialog d,
                                    TextView tv, int side) {
        CharSequence text = tv.getText();
        if (text == null || text.length() == 0) return 1;
        int avail = 0;
        try {
            if (d.getWindow() != null) {
                View decor = d.getWindow().getDecorView();
                if (decor != null) avail = decor.getWidth();
            }
        } catch (Throwable ignored) {
        }
        if (avail <= 0) {
            avail = Math.round(a.getResources()
                    .getDisplayMetrics().widthPixels * 0.9f);
        }
        avail -= side * 2;
        if (avail <= 0) return 1;
        android.graphics.Paint paint = tv.getPaint();
        int lines = 0;
        for (String part : text.toString().split("\n", -1)) {
            float w = paint.measureText(part);
            lines += Math.max(1,
                    (int) Math.ceil(w / (float) avail));
        }
        return Math.max(1, lines);
    }

    // Long wrapping message: no fixed height anywhere between
    // the text and the panel stack, so the whole message and
    // the whole button row are inside the window.
    private static void wrapMessage(Activity a, TextView tv,
                                    int side, int row) {
        float den = a.getResources().getDisplayMetrics().density;
        int padV = Math.round(8f * den);
        tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        tv.setIncludeFontPadding(false);
        tv.setPadding(side, padV, side, padV);
        tv.setMinimumHeight(row);
        if (tv.getLayoutParams() != null) {
            tv.getLayoutParams().height =
                    ViewGroup.LayoutParams.WRAP_CONTENT;
            tv.setLayoutParams(tv.getLayoutParams());
        }
        View up = tv.getParent() instanceof View
                ? (View) tv.getParent() : null;
        for (int i = 0; up != null && i < 3; i++) {
            up.setPadding(0, 0, 0, 0);
            up.setMinimumHeight(0);
            if (up.getLayoutParams() != null) {
                up.getLayoutParams().height =
                        ViewGroup.LayoutParams.WRAP_CONTENT;
                if (up.getLayoutParams() instanceof
                        LinearLayout.LayoutParams) {
                    ((LinearLayout.LayoutParams)
                            up.getLayoutParams()).weight = 0f;
                }
                up.setLayoutParams(up.getLayoutParams());
            }
            up = up.getParent() instanceof View
                    ? (View) up.getParent() : null;
        }
        tv.requestLayout();
    }

    private static void alignEmptyMessage(final Activity a,
                                          final AlertDialog d) {
        try {
            float den = a.getResources().getDisplayMetrics().density;
            int side = Math.round(CHROME_SIDE_DP * den);
            int id = a.getResources().getIdentifier(
                    "message", "id", "android");
            View m = id == 0 ? null : d.findViewById(id);
            if (!(m instanceof TextView)) return;
            TextView tv = (TextView) m;
            int lines = wrappedLines(a, d, tv, side);
            CharSequence text = tv.getText();
            if (lines > 2 || (text != null && text.length() > 80)) {
                wrapMessage(a, tv, side,
                        Math.round(CHROME_ROW_DP * den));
                if (d.getWindow() != null) {
                    WindowManager.LayoutParams attrs =
                            d.getWindow().getAttributes();
                    if (attrs != null && attrs.height > 0) {
                        attrs.height =
                                WindowManager.LayoutParams.WRAP_CONTENT;
                        d.getWindow().setAttributes(attrs);
                    }
                }
                return;
            }
            int row = Math.round(
                    (lines <= 1 ? 44f : 16f + lines * 20f) * den);
            tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            tv.setIncludeFontPadding(false);
            tv.setPadding(side, 0, side, 0);
            tv.setHeight(row);
            tv.setMinimumHeight(row);
            if (tv.getLayoutParams() != null) {
                tv.getLayoutParams().height = row;
                tv.setLayoutParams(tv.getLayoutParams());
            }
            View parent = tv.getParent() instanceof View
                    ? (View) tv.getParent() : null;
            if (parent != null) {
                parent.setPadding(0, 0, 0, 0);
                parent.setMinimumHeight(row);
                if (parent.getLayoutParams() != null) {
                    parent.getLayoutParams().height = row;
                    parent.setLayoutParams(parent.getLayoutParams());
                }
                View grand = parent.getParent() instanceof View
                        ? (View) parent.getParent() : null;
                if (grand != null) {
                    grand.setPadding(0, 0, 0, 0);
                    grand.setMinimumHeight(0);
                    if (grand.getLayoutParams() != null) {
                        grand.getLayoutParams().height =
                                ViewGroup.LayoutParams.WRAP_CONTENT;
                        grand.setLayoutParams(grand.getLayoutParams());
                    }
                }
            }
            if (d.getWindow() != null) {
                WindowManager.LayoutParams attrs =
                        d.getWindow().getAttributes();
                if (attrs != null && attrs.height > 0) {
                    attrs.height = WindowManager.LayoutParams.WRAP_CONTENT;
                    d.getWindow().setAttributes(attrs);
                }
            }
            tv.requestLayout();
        } catch (Throwable ignored) {
        }
    }

    private static void alignTrashRows(final Activity a, final AlertDialog d) {
        try {
            ListView list = d.getListView();
            if (list == null) {
                alignEmptyMessage(a, d);
                return;
            }
            float den = a.getResources().getDisplayMetrics().density;
            int side = Math.round(16f * den);
            int padV = Math.round(10f * den);
            list.setDividerHeight(1);
            int totalHeight = 0;
            for (int i = 0; i < list.getChildCount(); i++) {
                View child = list.getChildAt(i);
                if (!(child instanceof TextView)) continue;
                TextView tv = (TextView) child;
                CharSequence text = tv.getText();
                int lines = 1;
                if (text != null) {
                    for (int j = 0; j < text.length(); j++)
                        if (text.charAt(j) == '\n') lines++;
                }
                // Height follows the actual line count: two lines
                // (name / size) 64dp, three lines (with the
                // original place) 84dp, so no blank band is left
                // above the text. Same form as the material row
                // listener, which restyles these rows on layout.
                float heightDp = lines <= 1 ? 44f : 24f + lines * 20f;
                int height = Math.round(heightDp * den);
                totalHeight += height + 1;
                tv.setTextSize(16f);
                tv.setSingleLine(false);
                tv.setMaxLines(10);
                tv.setEllipsize(null);
                tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
                tv.setIncludeFontPadding(true);
                tv.setPadding(side, padV, side, padV);
                tv.setMinimumHeight(height);
                ViewGroup.LayoutParams lp = tv.getLayoutParams();
                if (lp != null) {
                    lp.height = height;
                    tv.setLayoutParams(lp);
                }
            }
            // The dialog list height was fixed from the single-line
            // 44dp row before these rows grew, which clipped the
            // size and original-place lines at the divider. Size
            // the list to the rows it actually holds.
            if (totalHeight > 0 && list.getLayoutParams() != null) {
                list.getLayoutParams().height = totalHeight;
                list.setLayoutParams(list.getLayoutParams());
            }
            list.requestLayout();
            if (d.getWindow() != null) {
                WindowManager.LayoutParams attrs =
                        d.getWindow().getAttributes();
                if (attrs != null && attrs.height > 0) {
                    attrs.height = WindowManager.LayoutParams.WRAP_CONTENT;
                    d.getWindow().setAttributes(attrs);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * One chrome for every AlertDialog popup. The generic shaping
     * often runs before show(), when the title, message and
     * button views do not exist yet, so some popups kept the
     * themed title position, missed the title/button dividers
     * and kept themed message/button spacing while others were
     * shaped after show(). Reassert the same form here and once
     * more after layout: title at the left in a 44dp row, 1dp
     * divider under the title and above the buttons, message
     * and button text centred vertically in their rows with
     * equal top/bottom margins, 16dp left edge everywhere, and
     * background/text colours following the colour mode.
     */
    // Single source for popup chrome, taken from the settings
    // popup (the reference, which does not move): title text,
    // title row, side edge, divider and button row for every
    // popup (settings, trash, delete, copy, sort) come from
    // these values and helpers, never from per-popup overrides.
    public static final float CHROME_TITLE_SP_MATERIAL = 18f;
    public static final float CHROME_TITLE_SP_CURRENT = 20f;
    public static final float CHROME_BUTTON_SP_MATERIAL = 16f;
    public static final float CHROME_BUTTON_SP_CURRENT = 14f;
    public static final float CHROME_ROW_DP = 44f;
    public static final float CHROME_SIDE_DP = 16f;
    public static final float CHROME_DIVIDER_DP = 1f;

    public static int chromeDividerColor(boolean dark) {
        return dark ? 0xFF4D4D4D : 0xFFE0E0E0;
    }

    public static int chromeTextColor(boolean dark) {
        return dark ? 0xFFEEEEEE : 0xFF212121;
    }

    // Title text exactly as the settings title: same size,
    // typeface, left edge and row height. Used for the
    // AlertDialog title and for the copy popup's own title
    // view, so both are decided here and nowhere else.
    public static void styleDialogTitle(TextView tv,
                                        boolean material,
                                        boolean dark) {
        if (tv == null) return;
        float den = tv.getResources().getDisplayMetrics().density;
        int row = Math.round(CHROME_ROW_DP * den);
        int side = Math.round(CHROME_SIDE_DP * den);
        tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        tv.setIncludeFontPadding(false);
        // One line in the settings row height: a long title
        // (remote location add) wrapped to a second line and
        // broke the row form when its frame was narrower than
        // the text.
        tv.setSingleLine(true);
        tv.setEllipsize(android.text.TextUtils.TruncateAt.END);
        tv.setPadding(side, 0, side, 0);
        tv.setHeight(row);
        tv.setMinimumHeight(row);
        tv.setTextColor(chromeTextColor(dark));
        tv.setTextSize(material ? CHROME_TITLE_SP_MATERIAL
                : CHROME_TITLE_SP_CURRENT);
        // Keep the current typeface: the dialog unification
        // must not replace the app/device font on titles.
    }

    public static View chromeDivider(Activity a, String tag,
                                     boolean dark) {
        View divider = new View(a);
        divider.setTag(tag);
        divider.setBackgroundColor(chromeDividerColor(dark));
        float den = a.getResources().getDisplayMetrics().density;
        divider.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                Math.max(1, Math.round(CHROME_DIVIDER_DP * den))));
        return divider;
    }

    public static void alignDialogChrome(final Activity a,
                                         final AlertDialog d) {
        try {
            if (a == null || d == null || d.getWindow() == null) return;
            final View decor = d.getWindow().getDecorView();
            if (decor == null) return;
            if (!Boolean.TRUE.equals(decor.getTag(0x6d663634))) {
                decor.setTag(0x6d663634, Boolean.TRUE);
                decor.post(new Runnable() {
                    public void run() { alignDialogChromeNow(a, d); }
                });
                // Once more after the window has laid out, so
                // shaping applied by the caller after show()
                // cannot leave the button row stretched.
                decor.postDelayed(new Runnable() {
                    public void run() { alignDialogChromeNow(a, d); }
                }, 80);
            }
            alignDialogChromeNow(a, d);
        } catch (Throwable ignored) {
        }
    }

    private static View findPanel(Activity a, AlertDialog d,
                                  String name) {
        int id = a.getResources().getIdentifier(name, "id", "android");
        return id == 0 ? null : d.findViewById(id);
    }

    private static void ensureDivider(Activity a, View decor,
                                      String tag, int color) {
        View existing = decor.findViewWithTag(tag);
        if (existing != null) {
            // A divider inserted earlier (for example by the
            // generic shaping) must keep the shared form; an
            // earlier run pinned the whole panel stack to one
            // row height and squeezed this line out of sight.
            existing.setBackgroundColor(color);
            existing.setVisibility(View.VISIBLE);
            if (existing.getLayoutParams() != null) {
                float den = a.getResources()
                        .getDisplayMetrics().density;
                existing.getLayoutParams().width =
                        ViewGroup.LayoutParams.MATCH_PARENT;
                existing.getLayoutParams().height = Math.max(1,
                        Math.round(CHROME_DIVIDER_DP * den));
                existing.setLayoutParams(
                        existing.getLayoutParams());
            }
            return;
        }
        // parentPanel: vertical LinearLayout holding topPanel,
        // contentPanel and buttonPanel.
        LinearLayout panel = null;
        java.util.ArrayDeque<View> queue =
                new java.util.ArrayDeque<View>();
        queue.add(decor);
        while (!queue.isEmpty() && panel == null) {
            View v = queue.poll();
            if (v instanceof LinearLayout
                    && ((LinearLayout) v).getOrientation()
                            == LinearLayout.VERTICAL
                    && v.findViewById(a.getResources()
                            .getIdentifier("topPanel", "id",
                                    "android")) != null
                    && v.findViewById(a.getResources()
                            .getIdentifier("buttonPanel", "id",
                                    "android")) != null) {
                panel = (LinearLayout) v;
                break;
            }
            if (v instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) v;
                for (int i = 0; i < g.getChildCount(); i++)
                    queue.add(g.getChildAt(i));
            }
        }
        if (panel == null) return;
        int topId = a.getResources().getIdentifier(
                "topPanel", "id", "android");
        int btnId = a.getResources().getIdentifier(
                "buttonPanel", "id", "android");
        int index = -1;
        for (int i = 0; i < panel.getChildCount(); i++) {
            View child = panel.getChildAt(i);
            if ("materialTitleDivider".equals(tag)
                    && child.getId() == topId) index = i + 1;
            if ("materialButtonDivider".equals(tag)
                    && child.getId() == btnId) index = i;
        }
        if (index < 0) return;
        boolean dark = color == chromeDividerColor(true);
        panel.addView(chromeDivider(a, tag, dark), index);
    }

    // Pin one row container to the settings row height: no themed
    // minimum height, padding or margin may add a blank band above
    // or below the text, and no fixed shorter height may clip it.
    private static void pinRow(View v, int row) {
        if (v == null) return;
        v.setPadding(v.getPaddingLeft(), 0, v.getPaddingRight(), 0);
        v.setMinimumHeight(row);
        if (v.getLayoutParams() != null) {
            v.getLayoutParams().height = row;
            if (v.getLayoutParams()
                    instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams mlp =
                        (ViewGroup.MarginLayoutParams)
                                v.getLayoutParams();
                mlp.topMargin = 0;
                mlp.bottomMargin = 0;
            }
            // A leftover layout weight stretches an exact-height
            // row to fill any extra window height, leaving a
            // blank band above the button text even though the
            // row height itself is the settings row height.
            if (v.getLayoutParams()
                    instanceof LinearLayout.LayoutParams) {
                ((LinearLayout.LayoutParams)
                        v.getLayoutParams()).weight = 0f;
            }
            v.setLayoutParams(v.getLayoutParams());
        }
    }

    // Button text exactly as the settings close row: same
    // size and typeface, centred, and always one line. A
    // label that does not fit its share of the row shrinks
    // instead of wrapping to a second line that the row
    // height then cuts off below.
    private static void styleDialogButton(
            android.widget.Button b, boolean material) {
        styleDialogButton(b, material, true, false, false);
    }

    private static void styleDialogButton(
            android.widget.Button b, boolean material,
            boolean dark, boolean positiveSlot,
            boolean multipleButtons) {
        float sp = material ? CHROME_BUTTON_SP_MATERIAL
                : CHROME_BUTTON_SP_CURRENT;
        b.setGravity(Gravity.CENTER);
        b.setIncludeFontPadding(false);
        b.setTextSize(sp);
        // Keep the current typeface and never force all caps:
        // only the text colour is unified here. The existing
        // single pressed-state glow layer is left untouched.
        b.setAllCaps(false);
        CharSequence cs = b.getText();
        String label = cs == null ? "" : cs.toString().trim();
        boolean closeOrCancel = "閉じる".equals(label)
                || "キャンセル".equals(label)
                || "いいえ".equals(label);
        boolean destructive = label.contains("削除")
                || label.contains("空にする");
        int base = chromeTextColor(dark);
        int accent = dark ? 0xFF00897B : 0xFF00796B;
        int disabled = dark ? 0xFF666666 : 0xFFBDBDBD;
        int active;
        if (destructive && positiveSlot) {
            active = 0xFFE57373;
        } else if (closeOrCancel || !positiveSlot
                || !multipleButtons) {
            active = base;
        } else {
            active = accent;
        }
        b.setTextColor(new ColorStateList(
                new int[][]{
                        new int[]{-android.R.attr.state_enabled},
                        new int[]{}},
                new int[]{disabled, active}));
        b.setSingleLine(true);
        b.setMaxLines(1);
        b.setEllipsize(android.text.TextUtils.TruncateAt.END);
        b.setAutoSizeTextTypeUniformWithConfiguration(
                10, Math.round(sp), 1,
                android.util.TypedValue.COMPLEX_UNIT_SP);
    }

    private static ColorStateList tealControlTint(boolean dark) {
        int active = dark ? 0xFF00897B : 0xFF00796B;
        int normal = dark ? 0xFFAAAAAA : 0xFF757575;
        int disabled = dark ? 0xFF555555 : 0xFFBDBDBD;
        return new ColorStateList(
                new int[][]{
                        new int[]{-android.R.attr.state_enabled},
                        new int[]{android.R.attr.state_checked},
                        new int[]{android.R.attr.state_selected},
                        new int[]{}},
                new int[]{disabled, active, active, normal});
    }

    private static void applyEditBorder(
            final android.widget.EditText et,
            boolean focused, boolean dark, boolean material) {
        float den = et.getResources()
                .getDisplayMetrics().density;
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.RECTANGLE);
        gd.setCornerRadius(material
                ? Math.round(8f * den) : 0f);
        gd.setColor(dark ? 0xFF262626 : 0xFFFFFFFF);
        int width = focused
                ? Math.max(2, Math.round(1.4f * den))
                : Math.max(1, Math.round(1f * den));
        int color = focused
                ? (dark ? 0xFF00897B : 0xFF00796B)
                : chromeDividerColor(dark);
        gd.setStroke(width, color);
        et.setBackground(gd);
    }

    private static boolean hasEditText(View view) {
        if (view == null) return false;
        if (view instanceof android.widget.EditText)
            return true;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++)
                if (hasEditText(group.getChildAt(i)))
                    return true;
        }
        return false;
    }

    // A dialog holding an input field must stay focusable
    // and able to raise the keyboard. Clear only the flags
    // and soft-input states that would stop that; dim,
    // animation and layout are left untouched.
    private static void restoreInputWindow(View decor,
                                           AlertDialog d) {
        try {
            if (!hasEditText(decor)) return;
            Window window = d.getWindow();
            if (window == null) return;
            window.clearFlags(
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                    | WindowManager.LayoutParams
                            .FLAG_ALT_FOCUSABLE_IM);
            WindowManager.LayoutParams attrs =
                    window.getAttributes();
            if (attrs != null) {
                int state = attrs.softInputMode
                        & WindowManager.LayoutParams
                                .SOFT_INPUT_MASK_STATE;
                if (state == WindowManager.LayoutParams
                                .SOFT_INPUT_STATE_HIDDEN
                        || state == WindowManager.LayoutParams
                                .SOFT_INPUT_STATE_ALWAYS_HIDDEN) {
                    window.setSoftInputMode(
                            (attrs.softInputMode
                            & ~WindowManager.LayoutParams
                                    .SOFT_INPUT_MASK_STATE)
                            | WindowManager.LayoutParams
                                    .SOFT_INPUT_STATE_UNSPECIFIED);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // Input fields and choice controls inside a dialog get
    // the settings tone (teal accent, subdued hint) without
    // moving, resizing or re-padding anything, and without
    // touching the pressed glow or the typeface.
    private static void polishDialogControls(
            View view, final boolean dark,
            final boolean material) {
        if (view == null) return;
        if (view instanceof android.widget.EditText) {
            final android.widget.EditText et =
                    (android.widget.EditText) view;
            // The tone pass must never leave a field unable
            // to take input: restore every switch that lets
            // a tap focus the field and raise the keyboard,
            // and clear any ancestor that blocks descendant
            // focus. Position, size and padding stay as set
            // by the screen that built the field.
            et.setEnabled(true);
            et.setFocusable(true);
            et.setFocusableInTouchMode(true);
            et.setClickable(true);
            et.setLongClickable(true);
            et.setCursorVisible(true);
            if (et.getInputType()
                    == android.text.InputType.TYPE_NULL)
                et.setInputType(
                        android.text.InputType.TYPE_CLASS_TEXT);
            ViewParent parent = et.getParent();
            while (parent instanceof ViewGroup) {
                ViewGroup group = (ViewGroup) parent;
                if (group.getDescendantFocusability()
                        == ViewGroup.FOCUS_BLOCK_DESCENDANTS)
                    group.setDescendantFocusability(
                            ViewGroup.FOCUS_AFTER_DESCENDANTS);
                parent = group.getParent();
            }
            if (!et.hasOnClickListeners()) {
                et.setOnClickListener(
                        new View.OnClickListener() {
                    public void onClick(View v) {
                        v.requestFocus();
                        InputMethodManager imm =
                                (InputMethodManager)
                                v.getContext().getSystemService(
                                        Context.INPUT_METHOD_SERVICE);
                        if (imm != null)
                            imm.showSoftInput(v, 0);
                    }
                });
            }
            et.setTextColor(chromeTextColor(dark));
            et.setHintTextColor(dark
                    ? 0xFF808080 : 0xFF757575);
            et.setBackgroundTintList(null);
            applyEditBorder(et, et.hasFocus(), dark, material);
            if (!Boolean.TRUE.equals(
                    et.getTag(0x6d663684))) {
                et.setTag(0x6d663684, Boolean.TRUE);
                final View.OnFocusChangeListener prev =
                        et.getOnFocusChangeListener();
                et.setOnFocusChangeListener(
                        new View.OnFocusChangeListener() {
                    public void onFocusChange(
                            View v, boolean hasFocus) {
                        applyEditBorder(et, hasFocus,
                                dark, material);
                        if (prev != null)
                            prev.onFocusChange(v, hasFocus);
                    }
                });
            }
        } else if (view instanceof android.widget.RadioButton) {
            android.widget.RadioButton rb =
                    (android.widget.RadioButton) view;
            rb.setButtonTintList(tealControlTint(dark));
            rb.setTextColor(chromeTextColor(dark));
        } else if (view instanceof android.widget.CheckBox) {
            android.widget.CheckBox cb =
                    (android.widget.CheckBox) view;
            cb.setButtonTintList(tealControlTint(dark));
            cb.setTextColor(chromeTextColor(dark));
        } else if (view instanceof android.widget.Switch) {
            android.widget.Switch sw =
                    (android.widget.Switch) view;
            sw.setThumbTintList(tealControlTint(dark));
            sw.setTrackTintList(tealControlTint(dark));
        } else if (view instanceof
                android.widget.CheckedTextView) {
            android.widget.CheckedTextView ctv =
                    (android.widget.CheckedTextView) view;
            ctv.setTextColor(chromeTextColor(dark));
            // The round selection mark itself keeps its
            // settled form; only its colour follows.
            Drawable mark = ctv.getCheckMarkDrawable();
            if (mark != null) {
                mark.setTintList(tealControlTint(dark));
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++)
                polishDialogControls(group.getChildAt(i),
                        dark, material);
        }
    }

    // Single pressed-state glow for modal dialogs, applied
    // last in the chrome pass. The dialog button glow used to
    // arrive only through the earlier materialDialog ripple
    // pass, and the later chrome/control shaping (button text
    // colour, input tone, row pinning, plugin clear-glow
    // touches after show) left every modal element with no
    // visible pressed feedback at all. A plain pressed-state
    // shape cannot be cleared by that shaping: it shows only
    // while pressed, fades out over 150ms like the other
    // buttons, and replaces any ripple/state layer so the
    // glow stays a single layer at the shared density
    // (dark white 0x66, light black 0x2e).
    private static StateListDrawable modalGlow(
            View view, boolean dark, boolean material,
            float radiusDp) {
        float den = view.getResources()
                .getDisplayMetrics().density;
        GradientDrawable pressed = new GradientDrawable();
        pressed.setShape(GradientDrawable.RECTANGLE);
        pressed.setCornerRadius(material
                ? Math.round(radiusDp * den) : 0f);
        pressed.setColor(dark ? 0x66FFFFFF : 0x2E000000);
        GradientDrawable normal = new GradientDrawable();
        normal.setShape(GradientDrawable.RECTANGLE);
        normal.setCornerRadius(material
                ? Math.round(radiusDp * den) : 0f);
        normal.setColor(0x00000000);
        StateListDrawable glow = new StateListDrawable();
        glow.addState(new int[]{android.R.attr.state_pressed},
                pressed);
        glow.addState(new int[]{}, normal);
        glow.setEnterFadeDuration(0);
        glow.setExitFadeDuration(150);
        return glow;
    }

    private static boolean hasClickableChild(ViewGroup group) {
        for (int i = 0; i < group.getChildCount(); i++) {
            View child = group.getChildAt(i);
            if (child.hasOnClickListeners()
                    || child.isClickable())
                return true;
        }
        return false;
    }

    private static boolean insideList(View view) {
        ViewParent parent = view.getParent();
        while (parent instanceof View) {
            if (parent instanceof android.widget.AbsListView)
                return true;
            parent = ((View) parent).getParent();
        }
        return false;
    }

    // Re-assert the pressed glow on every tappable element of
    // a modal dialog after all other shaping: footer buttons,
    // radio/check/switch rows, choice rows and input fields.
    // Containers, labels, the title/message and list rows
    // (which keep the list selector) are left alone, and no
    // position, size, padding or text form is touched.
    private static void applyModalGlow(
            View view, boolean dark, boolean material) {
        if (view == null) return;
        try {
            if (view instanceof android.widget.Button) {
                android.widget.Button b =
                        (android.widget.Button) view;
                // One layer only: no default pressed
                // background or elevation animator under the
                // foreground glow.
                b.setBackgroundColor(0);
                b.setStateListAnimator(null);
                b.setElevation(0f);
                b.setForeground(modalGlow(b, dark, material, 8f));
                b.setClipToOutline(false);
            } else if (view instanceof android.widget.EditText) {
                // The focus border stays as shaped; the
                // pressed glow rides in the foreground like
                // the plugin fields, replacing any earlier
                // foreground layer so it stays single.
                view.setForeground(
                        modalGlow(view, dark, material, 8f));
                view.setClipToOutline(false);
            } else if (view instanceof
                    android.widget.CompoundButton
                    || view instanceof
                    android.widget.CheckedTextView) {
                if (!insideList(view)) {
                    view.setForeground(
                            modalGlow(view, dark, material, 8f));
                    view.setClipToOutline(false);
                }
            } else if (!(view instanceof
                    android.widget.AbsListView)
                    && !(view instanceof android.widget.SeekBar)
                    && !(view instanceof
                    android.widget.ProgressBar)
                    && !(view instanceof
                    android.widget.ScrollView)
                    && (view.hasOnClickListeners()
                    || view.isClickable())
                    && !(view instanceof ViewGroup
                    && hasClickableChild((ViewGroup) view))
                    && !insideList(view)) {
                if (!view.isClickable())
                    view.setClickable(true);
                Drawable bg = view.getBackground();
                if (bg instanceof StateListDrawable) {
                    // Choice rows carry their pressed glow in
                    // the background; renew that single layer
                    // in place instead of stacking a second
                    // foreground layer over it.
                    view.setBackground(
                            modalGlow(view, dark, material, 8f));
                    Drawable fg = view.getForeground();
                    if (fg instanceof StateListDrawable
                            || fg instanceof android.graphics
                                    .drawable.RippleDrawable)
                        view.setForeground(null);
                } else {
                    view.setForeground(
                            modalGlow(view, dark, material, 16f));
                }
                view.setClipToOutline(false);
            }
        } catch (Throwable ignored) {
        }
        if (view instanceof ViewGroup
                && !(view instanceof android.widget.AbsListView)) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++)
                applyModalGlow(group.getChildAt(i),
                        dark, material);
        }
    }

    // Pin the whole button row, independently of the rest of
    // the chrome shaping: every container between a button and
    // the button panel, and the button panel itself, gets the
    // settings close-row height with no padding, margin,
    // minimum height or weight adding a blank band between
    // the divider and the button text.
    private static void pinButtonRow(Activity a, AlertDialog d) {
        try {
            boolean material = Boolean.TRUE.equals(
                    getField(a, "materialMode"));
            boolean dark = Boolean.TRUE.equals(
                    getField(a, "darkMode"));
            float den = a.getResources().getDisplayMetrics().density;
            int row = Math.round(CHROME_ROW_DP * den);
            int side = Math.round(CHROME_SIDE_DP * den);
            int btnPanelId = a.getResources().getIdentifier(
                    "buttonPanel", "id", "android");
            int parentPanelId = a.getResources().getIdentifier(
                    "parentPanel", "id", "android");
            int[] which = {DialogInterface.BUTTON_POSITIVE,
                    DialogInterface.BUTTON_NEUTRAL,
                    DialogInterface.BUTTON_NEGATIVE};
            // The platform button bar stacks its buttons
            // vertically when their measured width does not
            // fit, which put the trash item buttons in a
            // column while the delete confirmation stayed in
            // a row. Three long labels get narrow side
            // padding and no themed minimum width, and the
            // bar is told not to stack, so every three-button
            // popup keeps the delete confirmation's row form
            // (neutral, cancel, positive, left to right).
            int visible = 0;
            int textLen = 0;
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null
                        || b.getVisibility() != View.VISIBLE)
                    continue;
                visible++;
                if (b.getText() != null)
                    textLen += b.getText().length();
            }
            // Three buttons share equal thirds, so each label
            // only gets a third of the row: the settings side
            // padding left too little width and long labels
            // (delete permanently, cancel) wrapped to a second
            // line inside the row and were cut off below.
            // Narrow side padding for every three-button row,
            // whatever the total label length.
            int btnSide = side;
            if (visible >= 3)
                btnSide = Math.round(4f * den);
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null) continue;
                styleDialogButton(b, material, dark,
                        w == DialogInterface.BUTTON_POSITIVE,
                        visible >= 2);
                b.setPadding(btnSide, 0, btnSide, 0);
                b.setMinimumWidth(0);
                b.setMinWidth(0);
                b.setMinimumHeight(0);
                b.setHeight(row);
                if (b.getLayoutParams() != null) {
                    b.getLayoutParams().height = row;
                    if (b.getLayoutParams() instanceof
                            ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp =
                                (ViewGroup.MarginLayoutParams)
                                        b.getLayoutParams();
                        mlp.topMargin = 0;
                        mlp.bottomMargin = 0;
                    }
                    if (b.getLayoutParams() instanceof
                            LinearLayout.LayoutParams) {
                        LinearLayout.LayoutParams llp =
                                (LinearLayout.LayoutParams)
                                        b.getLayoutParams();
                        if (visible >= 3) {
                            // The platform bar groups cancel and
                            // positive at the right with a spacer
                            // between them and the neutral
                            // button, so cancel and restore sat
                            // close together while the left gap
                            // was wide. Three buttons share the
                            // row in equal thirds instead.
                            llp.width = 0;
                            llp.weight = 1f;
                            llp.leftMargin = 0;
                            llp.rightMargin = 0;
                        } else {
                            llp.weight = 0f;
                        }
                        llp.gravity = Gravity.CENTER_VERTICAL;
                    }
                    b.setLayoutParams(b.getLayoutParams());
                }
                View up = b.getParent() instanceof View
                        ? (View) b.getParent() : null;
                while (up != null && up.getId() != parentPanelId) {
                    pinRow(up, row);
                    up.setMinimumHeight(0);
                    // The compensated container can be shorter
                    // than the button itself; never clip the
                    // button text at the container edge.
                    if (up instanceof ViewGroup) {
                        ((ViewGroup) up).setClipChildren(false);
                        ((ViewGroup) up).setClipToPadding(false);
                    }
                    if (up instanceof LinearLayout) {
                        LinearLayout ll = (LinearLayout) up;
                        // Never a column: the button bar keeps
                        // the horizontal row form.
                        try {
                            java.lang.reflect.Method m =
                                    ll.getClass().getMethod(
                                            "setAllowStacking",
                                            boolean.class);
                            m.invoke(ll, Boolean.FALSE);
                        } catch (Throwable ignored2) {
                        }
                        ll.setOrientation(
                                LinearLayout.HORIZONTAL);
                        ll.setGravity(Gravity.CENTER_VERTICAL
                                | (ll.getGravity()
                                        & Gravity.HORIZONTAL_GRAVITY_MASK));
                    }
                    if (up.getId() == btnPanelId) break;
                    up = up.getParent() instanceof View
                            ? (View) up.getParent() : null;
                }
            }
            if (visible >= 3) {
                // The spacer that pushed cancel/positive to the
                // right must not take a share of the thirds.
                for (int w : which) {
                    android.widget.Button b = d.getButton(w);
                    if (b == null
                            || !(b.getParent() instanceof ViewGroup))
                        continue;
                    ViewGroup bar = (ViewGroup) b.getParent();
                    for (int i = 0; i < bar.getChildCount(); i++) {
                        View child = bar.getChildAt(i);
                        if (child instanceof android.widget.Button)
                            continue;
                        child.setVisibility(View.GONE);
                        if (child.getLayoutParams() != null) {
                            child.getLayoutParams().width = 0;
                            if (child.getLayoutParams() instanceof
                                    LinearLayout.LayoutParams) {
                                ((LinearLayout.LayoutParams)
                                        child.getLayoutParams())
                                        .weight = 0f;
                            }
                            child.setLayoutParams(
                                    child.getLayoutParams());
                        }
                    }
                    break;
                }
            }
            View buttonPanel = findPanel(a, d, "buttonPanel");
            pinRow(buttonPanel, row);
            if (buttonPanel != null)
                buttonPanel.setMinimumHeight(0);
            // No themed padding or margin on any ancestor of
            // the button panel may add a blank band below the
            // divider or under the buttons.
            View anc = buttonPanel;
            while (anc != null) {
                anc.setPadding(anc.getPaddingLeft(), 0,
                        anc.getPaddingRight(), 0);
                if (anc.getLayoutParams() instanceof
                        ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp =
                            (ViewGroup.MarginLayoutParams)
                                    anc.getLayoutParams();
                    if (anc != buttonPanel) {
                        mlp.topMargin = 0;
                        mlp.bottomMargin = 0;
                    }
                    anc.setLayoutParams(mlp);
                }
                anc = anc.getParent() instanceof View
                        ? (View) anc.getParent() : null;
            }
            View parentPanel = findPanel(a, d, "parentPanel");
            if (parentPanel != null) {
                parentPanel.setPadding(0, 0, 0, 0);
                parentPanel.setMinimumHeight(0);
                if (parentPanel.getLayoutParams() != null) {
                    parentPanel.getLayoutParams().height =
                            ViewGroup.LayoutParams.WRAP_CONTENT;
                    parentPanel.setLayoutParams(
                            parentPanel.getLayoutParams());
                }
            }
            if (d.getWindow() != null) {
                WindowManager.LayoutParams attrs =
                        d.getWindow().getAttributes();
                if (attrs != null) {
                    d.getWindow().setLayout(attrs.width,
                            WindowManager.LayoutParams.WRAP_CONTENT);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // The platform button bar can measure taller than the
    // exact row height it was given (the delete confirmation
    // button row came out taller than the title row even with
    // height, padding, margin, minimum height and weight all
    // pinned). Measure the laid-out bar once and take the
    // excess off its layout height, keeping that compensated
    // height for this dialog, so the row that is drawn is
    // exactly the title/settings row height.
    private static void compensateButtonRow(Activity a,
                                            AlertDialog d) {
        try {
            if (d.getWindow() == null) return;
            View decor = d.getWindow().getDecorView();
            View buttonPanel = findPanel(a, d, "buttonPanel");
            if (decor == null || buttonPanel == null
                    || buttonPanel.getLayoutParams() == null)
                return;
            float den = a.getResources()
                    .getDisplayMetrics().density;
            int row = Math.round(CHROME_ROW_DP * den);
            Object saved = decor.getTag(0x6d663635);
            int layoutHeight;
            if (saved instanceof Integer) {
                layoutHeight = ((Integer) saved).intValue();
            } else {
                int actual = buttonPanel.getHeight();
                if (actual <= row) return;
                layoutHeight = row - (actual - row);
                // A bar measuring far over the row means its
                // content is not in the row form (for example
                // a wrapped label); crushing the container
                // then only cuts the buttons off below, so
                // leave the exact row height in that case.
                if (layoutHeight < row * 3 / 4) return;
                decor.setTag(0x6d663635,
                        Integer.valueOf(layoutHeight));
            }
            // Every container between a button and the button
            // panel gets the compensated height, so no inner
            // frame keeps the excess either.
            View up = null;
            int[] which = {DialogInterface.BUTTON_POSITIVE,
                    DialogInterface.BUTTON_NEUTRAL,
                    DialogInterface.BUTTON_NEGATIVE};
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b != null && b.getParent() instanceof View) {
                    up = (View) b.getParent();
                    break;
                }
            }
            if (up == null) up = buttonPanel;
            while (up != null) {
                up.setPadding(up.getPaddingLeft(), 0,
                        up.getPaddingRight(), 0);
                up.setMinimumHeight(0);
                if (up.getLayoutParams() != null) {
                    up.getLayoutParams().height = layoutHeight;
                    up.setLayoutParams(up.getLayoutParams());
                }
                if (up == buttonPanel) break;
                up = up.getParent() instanceof View
                        ? (View) up.getParent() : null;
            }
        } catch (Throwable ignored) {
        }
    }

    private static void alignDialogChromeNow(Activity a,
                                             AlertDialog d) {
        try {
            if (d.getWindow() == null) return;
            View decor = d.getWindow().getDecorView();
            if (decor == null) return;
            // Button row first, in its own guard, so it is
            // pinned even if a later shaping step fails.
            pinButtonRow(a, d);
            boolean dark = Boolean.TRUE.equals(getField(a, "darkMode"));
            // Same text form as the settings popup, which is the
            // reference: the generic shaping sets these sizes only
            // when it runs after show(), so popups shaped before
            // show() kept the themed title/message/button sizes
            // and each popup looked different. Reassert them here.
            boolean material = Boolean.TRUE.equals(
                    getField(a, "materialMode"));
            float den = a.getResources().getDisplayMetrics().density;
            int row = Math.round(CHROME_ROW_DP * den);
            int side = Math.round(16f * den);
            int textColor = chromeTextColor(dark);
            int dividerColor = chromeDividerColor(dark);
            View title = findPanel(a, d, "alertTitle");
            if (title instanceof TextView) {
                TextView tv = (TextView) title;
                styleDialogTitle(tv, material, dark);
                View parent = tv.getParent() instanceof View
                        ? (View) tv.getParent() : null;
                if (tv.getLayoutParams() != null) {
                    tv.getLayoutParams().height = row;
                    if (parent instanceof LinearLayout
                            && ((LinearLayout) parent)
                                    .getOrientation()
                                    == LinearLayout.HORIZONTAL
                            && tv.getLayoutParams() instanceof
                                    LinearLayout.LayoutParams) {
                        // The title template is a horizontal
                        // frame (icon + title). MATCH_PARENT
                        // there left the title narrower than
                        // its text, so a long title wrapped
                        // to two lines inside the 44dp row.
                        // Give it all remaining width instead.
                        LinearLayout.LayoutParams llp =
                                (LinearLayout.LayoutParams)
                                        tv.getLayoutParams();
                        llp.width = 0;
                        llp.weight = 1f;
                        llp.leftMargin = 0;
                        llp.rightMargin = 0;
                    } else {
                        tv.getLayoutParams().width =
                                ViewGroup.LayoutParams.MATCH_PARENT;
                    }
                    tv.setLayoutParams(tv.getLayoutParams());
                }
                // An unused icon slot must not take title width.
                View icon = findPanel(a, d, "icon");
                if (icon != null
                        && icon.getVisibility() != View.VISIBLE
                        && icon.getLayoutParams() != null) {
                    icon.getLayoutParams().width = 0;
                    if (icon.getLayoutParams() instanceof
                            ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp =
                                (ViewGroup.MarginLayoutParams)
                                        icon.getLayoutParams();
                        mlp.leftMargin = 0;
                        mlp.rightMargin = 0;
                    }
                    icon.setLayoutParams(icon.getLayoutParams());
                    icon.setPadding(0, 0, 0, 0);
                }
                // Pin only the title template/topPanel row.
                // Its parent is the whole panel stack
                // (top+content+button); pinning that to one
                // row squeezed the title divider and content.
                pinRow(parent, row);
                if (parent != null) parent.setPadding(0, 0, 0, 0);
                if (parent != null
                        && parent.getParent() instanceof View) {
                    View stack = (View) parent.getParent();
                    stack.setMinimumHeight(0);
                    if (stack.getLayoutParams() != null
                            && stack.getLayoutParams().height
                                    == row) {
                        stack.getLayoutParams().height =
                                ViewGroup.LayoutParams.WRAP_CONTENT;
                        stack.setLayoutParams(
                                stack.getLayoutParams());
                    }
                }
            }
            View message = findPanel(a, d, "message");
            if (message instanceof TextView) {
                TextView tv = (TextView) message;
                CharSequence text = tv.getText();
                tv.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
                tv.setIncludeFontPadding(false);
                tv.setPadding(side, 0, side, 0);
                // Empty states (trash, playlist) share the
                // subdued tone; row height stays as settled.
                if (text != null
                        && text.toString().contains("空です")) {
                    tv.setTextColor(dark
                            ? 0xFFAAAAAA : 0xFF757575);
                } else {
                    tv.setTextColor(textColor);
                }
                tv.setTextSize(material ? 14f : 16f);
                tv.setMinimumHeight(row);
                int lines = wrappedLines(a, d, tv, side);
                // Short messages get the row height their lines
                // need; a message that wraps past two lines
                // (connection failure with its diagnostic line)
                // keeps wrap height with no fixed frame between
                // it and the button row, so nothing is clipped
                // or overlapped by the divider.
                if (lines > 2
                        || (text != null && text.length() > 80)) {
                    wrapMessage(a, tv, side, row);
                } else {
                    int height = Math.round(
                            (lines <= 1 ? 44f : 16f + lines * 20f)
                                    * den);
                    tv.setHeight(height);
                    if (tv.getLayoutParams() != null) {
                        tv.getLayoutParams().height = height;
                        tv.setLayoutParams(tv.getLayoutParams());
                    }
                    View parent = tv.getParent() instanceof View
                            ? (View) tv.getParent() : null;
                    if (parent != null) {
                        parent.setPadding(0, 0, 0, 0);
                        parent.setMinimumHeight(0);
                        if (parent.getLayoutParams() != null) {
                            parent.getLayoutParams().height = height;
                            parent.setLayoutParams(
                                    parent.getLayoutParams());
                            View grand = parent.getParent() instanceof View
                                    ? (View) parent.getParent() : null;
                            if (grand != null) {
                                grand.setPadding(0, 0, 0, 0);
                                grand.setMinimumHeight(0);
                                if (grand.getLayoutParams() != null) {
                                    grand.getLayoutParams().height =
                                            ViewGroup.LayoutParams.WRAP_CONTENT;
                                    grand.setLayoutParams(
                                            grand.getLayoutParams());
                                }
                            }
                        }
                    }
                }
            }
            ListView list = d.getListView();
            if (list != null) {
                list.setPadding(0, 0, 0, 0);
                list.setClipToPadding(false);
                // Row dividers reaching both edges, like the
                // settings rows.
                list.setDivider(new android.graphics.drawable
                        .ColorDrawable(dividerColor));
                list.setDividerHeight(Math.max(1, Math.round(den)));
            }
            // No themed padding or margin around the panels, so
            // the button row sits directly under its divider in
            // a 44dp row (the sort cancel sat low with a blank
            // band above it).
            String[] panelNames = {"topPanel", "contentPanel",
                    "buttonPanel"};
            for (String panelName : panelNames) {
                View panel = findPanel(a, d, panelName);
                if (panel == null) continue;
                panel.setPadding(0, 0, 0, 0);
                if (panel.getLayoutParams()
                        instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp =
                            (ViewGroup.MarginLayoutParams)
                                    panel.getLayoutParams();
                    mlp.topMargin = 0;
                    mlp.bottomMargin = 0;
                    mlp.leftMargin = 0;
                    mlp.rightMargin = 0;
                    if ("buttonPanel".equals(panelName)
                            || "topPanel".equals(panelName))
                        mlp.height = row;
                    panel.setLayoutParams(mlp);
                }
                if ("buttonPanel".equals(panelName)
                        || "topPanel".equals(panelName))
                    panel.setMinimumHeight(row);
            }
            // The panel stack itself must not add themed
            // padding around the 44dp title and button rows.
            View parentPanel = findPanel(a, d, "parentPanel");
            if (parentPanel != null) {
                parentPanel.setPadding(0, 0, 0, 0);
                parentPanel.setMinimumHeight(0);
                if (parentPanel.getLayoutParams()
                        instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp =
                            (ViewGroup.MarginLayoutParams)
                                    parentPanel.getLayoutParams();
                    mlp.topMargin = 0;
                    mlp.bottomMargin = 0;
                    mlp.leftMargin = 0;
                    mlp.rightMargin = 0;
                    mlp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    parentPanel.setLayoutParams(mlp);
                }
            }
            // A custom-view dialog with its own title row (no
            // alertTitle) must reach both edges like the
            // settings dialog, so its title divider is not
            // inset by the custom panel padding.
            if (findPanel(a, d, "alertTitle") == null) {
                View customPanel = findPanel(a, d, "customPanel");
                if (customPanel != null) {
                    customPanel.setPadding(0, 0, 0, 0);
                    customPanel.setMinimumHeight(0);
                    if (customPanel.getLayoutParams()
                            instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp =
                                (ViewGroup.MarginLayoutParams)
                                        customPanel.getLayoutParams();
                        mlp.topMargin = 0;
                        mlp.bottomMargin = 0;
                        mlp.leftMargin = 0;
                        mlp.rightMargin = 0;
                        customPanel.setLayoutParams(mlp);
                    }
                }
            }
            int[] which = {DialogInterface.BUTTON_POSITIVE,
                    DialogInterface.BUTTON_NEUTRAL,
                    DialogInterface.BUTTON_NEGATIVE};
            android.widget.Button any = null;
            int visibleButtons = 0;
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b != null
                        && b.getVisibility() == View.VISIBLE
                        && b.getText() != null
                        && b.getText().length() > 0)
                    visibleButtons++;
            }
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null) continue;
                if (any == null) any = b;
                styleDialogButton(b, material, dark,
                        w == DialogInterface.BUTTON_POSITIVE,
                        visibleButtons >= 2);
                // Keep the side padding pinButtonRow chose:
                // three long labels need the narrow form to
                // stay in one row.
                b.setPadding(b.getPaddingLeft(), 0,
                        b.getPaddingRight(), 0);
                b.setMinimumWidth(0);
                b.setMinWidth(0);
                b.setMinimumHeight(0);
                b.setHeight(row);
                if (b.getLayoutParams() != null) {
                    b.getLayoutParams().height = row;
                    b.setLayoutParams(b.getLayoutParams());
                }
            }
            // Every container between the buttons and the panel
            // stack gets the same 44dp row as the settings close
            // row, so the button text sits in the middle of its
            // row and is not clipped at the popup bottom.
            if (any != null) {
                View up = any.getParent() instanceof View
                        ? (View) any.getParent() : null;
                pinRow(up, row);
                if (up != null
                        && up.getParent() instanceof View) {
                    View stack = (View) up.getParent();
                    stack.setMinimumHeight(0);
                    if (stack.getLayoutParams() != null
                            && stack.getLayoutParams().height
                                    == row) {
                        stack.getLayoutParams().height =
                                ViewGroup.LayoutParams.WRAP_CONTENT;
                        stack.setLayoutParams(
                                stack.getLayoutParams());
                    }
                }
            }
            polishDialogControls(decor, dark, material);
            restoreInputWindow(decor, d);
            ensureDivider(a, decor, "materialTitleDivider",
                    dividerColor);
            ensureDivider(a, decor, "materialButtonDivider",
                    dividerColor);
            // The window height may have been fixed before this
            // shaping ran; let it wrap the shaped content so the
            // button row is never cut off at the bottom.
            WindowManager.LayoutParams attrs =
                    d.getWindow().getAttributes();
            if (attrs != null
                    && attrs.height != WindowManager.LayoutParams
                            .WRAP_CONTENT) {
                d.getWindow().setLayout(attrs.width,
                        WindowManager.LayoutParams.WRAP_CONTENT);
            }
            compensateButtonRow(a, d);
            // Pressed glow last, after every shaping pass
            // above, so nothing later in this pass can clear
            // it. This runs again on the posted and 80ms
            // passes, covering dialogs shaped before show()
            // whose buttons and rows only exist afterwards.
            applyModalGlow(decor, dark, material);
            decor.requestLayout();
        } catch (Throwable ignored) {
        }
    }

    public static void alignTrashDialog(final Activity a, final AlertDialog d) {
        // Title, dividers and button row come from the shared
        // chrome only; no trash-only override here.
        alignDialogChrome(a, d);
        try {
            alignTrashRows(a, d);
            // Rows may not be laid out yet at show time; restyle
            // once the list has its children.
            ListView list = d.getListView();
            if (list != null) {
                list.post(new Runnable() {
                    public void run() { alignTrashRows(a, d); }
                });
            } else {
                int mid = a.getResources().getIdentifier(
                        "message", "id", "android");
                View m = mid == 0 ? null : d.findViewById(mid);
                if (m != null) {
                    m.post(new Runnable() {
                        public void run() { alignTrashRows(a, d); }
                    });
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static int navBackdropGen;

    /**
     * Folder navigation slides the list itself, so the area it
     * vacates shows the browse root behind it. That root carries
     * the screen background colour while the list carries its own
     * (black in dark mode, white in light), which left a band of
     * the wrong colour at the side during the animation. Paint
     * the root with the list colour for the animation, then put
     * the screen colour back.
     */
    public static void navBackdrop(final Activity a, View animated) {
        try {
            Object root = getField(a, "browseRoot");
            if (!(root instanceof View) || animated == null) return;
            final View browseRoot = (View) root;
            int listColor;
            Drawable bg = animated.getBackground();
            if (bg instanceof ColorDrawable) {
                listColor = ((ColorDrawable) bg).getColor();
            } else {
                Object dark = getField(a, "darkMode");
                listColor = Boolean.TRUE.equals(dark)
                        ? 0xFF000000 : 0xFFFFFFFF;
            }
            browseRoot.setBackgroundColor(listColor);
            final int gen = ++navBackdropGen;
            browseRoot.postDelayed(new Runnable() {
                public void run() {
                    if (gen != navBackdropGen) return;
                    Object dark = getField(a, "darkMode");
                    browseRoot.setBackgroundColor(Boolean.TRUE.equals(dark)
                            ? 0xFF121212 : 0xFFF7F7F9);
                }
            }, 500);
        } catch (Throwable ignored) {
        }
    }
}
