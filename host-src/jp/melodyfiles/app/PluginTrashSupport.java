package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Environment;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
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
                // Same line spacing on every row, so the text
                // line and the bar line sit at the same heights
                // in every item (storage analysis rows included).
                tv.setLineSpacing(0f, 1f);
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
            // Cap at the screen height minus the title row, the
            // button row and the window margins, so a long list
            // scrolls inside the dialog and the button row stays
            // on screen.
            int maxHeight = a.getResources().getDisplayMetrics()
                    .heightPixels - Math.round(120f * den);
            if (maxHeight > 0 && totalHeight > maxHeight)
                totalHeight = maxHeight;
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
        tv.setTypeface(material
                ? Typeface.create("sans-serif-medium", 0)
                : Typeface.DEFAULT);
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

    // Shared button text form for every popup: the settings
    // close row's size and typeface, one line like the title,
    // shrinking instead of wrapping when three buttons share
    // equal thirds and a long label does not fit its third.
    private static void styleDialogButton(
            android.widget.Button b, boolean material) {
        float sp = material ? CHROME_BUTTON_SP_MATERIAL
                : CHROME_BUTTON_SP_CURRENT;
        b.setGravity(Gravity.CENTER);
        b.setIncludeFontPadding(false);
        b.setTextSize(sp);
        b.setTypeface(Typeface.DEFAULT);
        b.setAllCaps(!material);
        b.setSingleLine(true);
        b.setMaxLines(1);
        b.setEllipsize(android.text.TextUtils.TruncateAt.END);
        b.setAutoSizeTextTypeUniformWithConfiguration(
                10, Math.round(sp), 1,
                android.util.TypedValue.COMPLEX_UNIT_SP);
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
            // only gets a third of the row: narrow side
            // padding for every three-button popup, whatever
            // the total label length, so no label wraps.
            int btnSide = side;
            if (visible >= 3)
                btnSide = Math.round(4f * den);
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null) continue;
                styleDialogButton(b, material);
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
                    // A compensated frame shorter than the
                    // button itself must not clip the text.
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
                // Never crush the row below three quarters of
                // the exact height; past that the excess is
                // not the bar's own measuring, and shrinking
                // further would clip the button text.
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
                tv.setTextColor(textColor);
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
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b == null) continue;
                if (any == null) any = b;
                styleDialogButton(b, material);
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
            capDialogContent(a, d, decor);
            applyModalGlow(decor, dark, material, den);
            // The dialog's own buttons by name as well, so close,
            // cancel and back get the glow even if the walk above
            // could not reach them through the panel stack.
            for (int w : which) {
                android.widget.Button b = d.getButton(w);
                if (b != null) applyModalGlow(b, dark, material, den);
            }
            decor.requestLayout();
        } catch (Throwable ignored) {
        }
    }


    // Modal pressed glow, reasserted at the end of every chrome
    // shaping pass. The generic shaping gives dialog buttons a
    // foreground ripple, but later shaping (button row pinning,
    // caller styling after show(), plugin styling) can leave the
    // buttons with no visible pressed state at all. A plain
    // pressed-state layer shows only while pressed, fades out in
    // 150ms on release, never spreads like a ripple, and is a
    // single layer: the background stays transparent and any
    // earlier foreground is replaced, not stacked.
    private static StateListDrawable modalGlow(boolean dark,
                                               boolean material,
                                               float radiusDp,
                                               float den) {
        int pressed = dark ? 0x66FFFFFF : 0x2E000000;
        // The frame these rows and buttons sit in is square in
        // both designs (full-width rows between dividers, the
        // 44dp button row), so the glow is square too. A rounded
        // glow inside a square frame left the corners dark.
        float radius = 0f;
        GradientDrawable on = new GradientDrawable();
        on.setShape(GradientDrawable.RECTANGLE);
        on.setColor(pressed);
        on.setCornerRadius(radius);
        GradientDrawable off = new GradientDrawable();
        off.setShape(GradientDrawable.RECTANGLE);
        off.setColor(0x00000000);
        off.setCornerRadius(radius);
        StateListDrawable d = new StateListDrawable();
        d.addState(new int[]{android.R.attr.state_pressed}, on);
        d.addState(new int[]{}, off);
        d.setEnterFadeDuration(0);
        d.setExitFadeDuration(150);
        return d;
    }

    private static void setModalGlow(View v, boolean dark,
                                     boolean material, float den) {
        // Skip when the glow already on the view is the one this
        // pass put there, so re-shaping while a finger is down
        // does not restart the pressed state.
        Object mark = v.getTag(0x6d663635);
        if (mark != null && mark == v.getForeground()) return;
        StateListDrawable glow = modalGlow(dark, material, 8f, den);
        v.setForeground(glow);
        v.setForegroundGravity(Gravity.FILL);
        v.setClipToOutline(false);
        v.setTag(0x6d663635, glow);
        v.refreshDrawableState();
    }

    private static boolean hasClickableChild(ViewGroup g) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.hasOnClickListeners() || c.isClickable()) return true;
            if (c instanceof ViewGroup
                    && hasClickableChild((ViewGroup) c)) return true;
        }
        return false;
    }

    private static void applyModalGlow(View v, boolean dark,
                                       boolean material, float den) {
        if (v == null) return;
        try {
            if (v instanceof android.widget.Button) {
                android.widget.Button b = (android.widget.Button) v;
                b.setStateListAnimator(null);
                b.setElevation(0f);
                // Bottom buttons (close, cancel, back and the
                // rest) carry the glow as their background, not
                // as a foreground: the generic shaping replaces
                // the button foreground with its ripple and later
                // passes can clear it, which left these buttons
                // with no pressed state at all. The background
                // pressed layer is the single glow layer, square
                // like the button row frame, and the foreground
                // is cleared so the two never stack. Position,
                // size, text and shape are untouched.
                Object mark = b.getTag(0x6d663636);
                if (mark == null || mark != b.getBackground()) {
                    StateListDrawable glow =
                            modalGlow(dark, material, 0f, den);
                    b.setBackground(glow);
                    b.setTag(0x6d663636, glow);
                }
                b.setForeground(null);
                b.setTag(0x6d663635, null);
                b.refreshDrawableState();
                return;
            }
            if (v instanceof android.widget.EditText) {
                // Pressed layer over the existing input frame;
                // the frame, focus form and tap-to-type behaviour
                // are left exactly as they are.
                setModalGlow(v, dark, material, den);
                return;
            }
            if (v instanceof android.widget.CompoundButton
                    || v instanceof android.widget.CheckedTextView) {
                setModalGlow(v, dark, material, den);
            } else if (v instanceof android.widget.AbsListView) {
                android.widget.AbsListView list =
                        (android.widget.AbsListView) v;
                // The selector is the list rows' single glow
                // layer. A themed selector or ripple selector
                // fades its pressed layer in after the touch
                // layer, which reads as the glow strengthening
                // in a second step, so it is replaced with the
                // plain pressed-state layer (once; the mark
                // keeps later passes from restarting it).
                Object mark = list.getTag(0x6d663637);
                if (mark == null || mark != list.getSelector()) {
                    StateListDrawable glow =
                            modalGlow(dark, material, 0f, den);
                    list.setSelector(glow);
                    list.setTag(0x6d663637, glow);
                }
                list.setDrawSelectorOnTop(true);
                return;
            } else if (v instanceof android.widget.SeekBar
                    || v instanceof android.widget.ProgressBar
                    || v instanceof android.widget.ScrollView) {
                // No glow on the container itself; children below
                // still get theirs.
            } else if (v.hasOnClickListeners() || v.isClickable()) {
                // A clickable row that also holds a clickable
                // child (the extension rows hold their ON/OFF
                // label) still carries its own pressed layer:
                // construction gave it a foreground ripple, and
                // skipping it here left that ripple in place.
                // A ripple shows its touch layer first and its
                // pressed layer after, so the glow strengthened
                // in a second step while held. Every clickable
                // view therefore gets exactly one plain
                // pressed-state layer, container or not; a
                // pressed child does not press its parent, so
                // the two never light together.
                if (v.getBackground() instanceof StateListDrawable
                        || v.getBackground()
                                instanceof RippleDrawable) {
                    // A pressed-state or ripple background is
                    // replaced with the shared density and any
                    // foreground is cleared so the two never
                    // stack.
                    Object mark = v.getTag(0x6d663636);
                    if (mark == null || mark != v.getBackground()) {
                        StateListDrawable glow =
                                modalGlow(dark, material, 8f, den);
                        v.setBackground(glow);
                        v.setTag(0x6d663636, glow);
                    }
                    v.setForeground(null);
                    v.setTag(0x6d663635, null);
                    v.refreshDrawableState();
                } else {
                    setModalGlow(v, dark, material, den);
                }
            }
        } catch (Throwable ignored) {
        }
        if (v instanceof ViewGroup
                && !(v instanceof android.widget.AbsListView)) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                applyModalGlow(g.getChildAt(i), dark, material, den);
            }
        }
    }

    // Content taller than the screen must scroll inside the
    // dialog instead of pushing the title row or the button row
    // off screen. Cap the list, any scroll area and a long
    // message at the screen height minus the title row, the
    // button row and the window margins; shorter content keeps
    // its exact current height.
    private static void capDialogContent(Activity a, AlertDialog d,
                                         View decor) {
        try {
            float den = a.getResources().getDisplayMetrics().density;
            int max = a.getResources().getDisplayMetrics().heightPixels
                    - Math.round(120f * den);
            if (max <= 0) return;
            ListView list = d.getListView();
            if (list != null && list.getLayoutParams() != null
                    && list.getLayoutParams().height > max) {
                list.getLayoutParams().height = max;
                list.setLayoutParams(list.getLayoutParams());
            }
            capScrollAreas(decor, max);
            View message = findPanel(a, d, "message");
            if (message instanceof TextView) {
                TextView tv = (TextView) message;
                if (tv.getLayoutParams() != null
                        && tv.getLayoutParams().height > max) {
                    tv.getLayoutParams().height = max;
                    tv.setLayoutParams(tv.getLayoutParams());
                }
                tv.setMaxHeight(max);
                if (tv.getHeight() > max || tv.getLineCount() > 12) {
                    tv.setMovementMethod(android.text.method
                            .ScrollingMovementMethod.getInstance());
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void capScrollAreas(View v, int max) {
        if (v == null) return;
        if (v instanceof android.widget.ScrollView
                && v.getLayoutParams() != null
                && v.getLayoutParams().height > max) {
            v.getLayoutParams().height = max;
            v.setLayoutParams(v.getLayoutParams());
        }
        if (v instanceof ViewGroup
                && !(v instanceof android.widget.AbsListView)) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                capScrollAreas(g.getChildAt(i), max);
            }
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
