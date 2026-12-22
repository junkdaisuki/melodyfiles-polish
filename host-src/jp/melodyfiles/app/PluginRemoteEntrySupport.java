package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.content.res.ColorStateList;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Rows on the remote connection screen for the FTP/SFTP plugin jar.
 * The plugin itself lives in the separate jar. When that extension is
 * added and ON, its connections are listed directly among the remote
 * locations in the same row form as the other remote items, followed by
 * the FTP/SFTP entry row that opens the plugin connection list.
 * When the plugin is OFF or not added, nothing is shown.
 */
public final class PluginRemoteEntrySupport {
    private PluginRemoteEntrySupport() {}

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

    // Pressed-only glow: no ripple, so no grey band stays after
    // release, cancel, slight swipe, dismiss, or returning.
    private static StateListDrawable pressedGlow(Activity a, boolean dark, float radiusDp) {
        StateListDrawable d = new StateListDrawable();
        GradientDrawable on = new GradientDrawable();
        on.setShape(GradientDrawable.RECTANGLE);
        on.setColor(dark ? 0x33FFFFFF : 0x22000000);
        on.setCornerRadius(radiusDp * a.getResources().getDisplayMetrics().density);
        GradientDrawable off = new GradientDrawable();
        off.setShape(GradientDrawable.RECTANGLE);
        off.setColor(0x00000000);
        off.setCornerRadius(radiusDp * a.getResources().getDisplayMetrics().density);
        d.addState(new int[]{android.R.attr.state_pressed}, on);
        d.addState(new int[]{}, off);
        return d;
    }
    private static void clearGlow(View v) {
        try {
            v.cancelPendingInputEvents();
            v.setPressed(false);
            if (v.getBackground() != null) v.getBackground().setState(new int[]{});
            if (v.getForeground() != null) v.getForeground().setState(new int[]{});
            v.jumpDrawablesToCurrentState();
            v.invalidate();
        } catch (Throwable ignored) {}
    }
    private static void clearGlowTree(View v) {
        if (v == null) return;
        clearGlow(v);
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) clearGlowTree(g.getChildAt(i));
        }
    }
    private static boolean isDark(Activity a) {
        Object dark = getField(a, "darkMode");
        return dark instanceof Boolean && (Boolean) dark;
    }

    private static String[] pluginModule(Activity a) {
        String[] m = pluginInstalled(a);
        if (m == null) return null;
        Object on = call(a, "extOn", new Class<?>[]{String.class}, "ftpsftp");
        return Boolean.TRUE.equals(on) ? m : null;
    }

    private static String[] pluginInstalled(Activity a) {
        Object modules = call(a, "buildExtModules", new Class<?>[0]);
        if (!(modules instanceof List)) return null;
        for (Object item : (List<?>) modules) {
            if (!(item instanceof String[])) continue;
            String[] m = (String[]) item;
            if (m.length >= 4 && "ftpsftp".equals(m[0]) && "plugin".equals(m[3])) {
                return m;
            }
        }
        return null;
    }

    // Home remote tile caption: while the FTP/SFTP plugin is ON
    // "FTP / SFTP" is added below "SMB" at the same 10sp size as the
    // other home captions; when OFF or not added the original "SMB"
    // only caption stays. The tile position and size do not change.
    // The tile centers its content, so the extra caption line would
    // push the icon and the "リモート" title up above the other tiles.
    // A top margin on the icon equal to the extra caption height
    // cancels that shift exactly: the centered group grows by twice
    // the extra height, half above the icon and half in the second
    // caption line below, leaving icon and title at the same height
    // as the other home tiles in both states.
    public static void refreshHomeCaption(Activity a) {
        try {
            Object captions = getField(a, "tileCaptions");
            if (!(captions instanceof java.util.Map)) return;
            Object v = ((java.util.Map<?, ?>) captions).get("リモート");
            if (!(v instanceof TextView)) return;
            TextView caption = (TextView) v;
            boolean on = pluginModule(a) != null;
            int extra = 0;
            if (on) {
                caption.setIncludeFontPadding(false);
                caption.setLineSpacing(0f, 0.9f);
                caption.setTextSize(10f);
                caption.setText("SMB\nFTP / SFTP");
                int twoLines = measureCaption(caption);
                caption.setIncludeFontPadding(true);
                caption.setLineSpacing(0f, 1f);
                caption.setText("SMB");
                int oneLine = measureCaption(caption);
                caption.setIncludeFontPadding(false);
                caption.setLineSpacing(0f, 0.9f);
                caption.setText("SMB\nFTP / SFTP");
                extra = Math.max(0, twoLines - oneLine);
            } else {
                caption.setIncludeFontPadding(true);
                caption.setLineSpacing(0f, 1f);
                caption.setTextSize(10f);
                caption.setText("SMB");
            }
            if (caption.getParent() instanceof LinearLayout) {
                LinearLayout tile = (LinearLayout) caption.getParent();
                if (tile.getChildCount() > 0) {
                    View icon = tile.getChildAt(0);
                    if (icon.getLayoutParams()
                            instanceof LinearLayout.LayoutParams) {
                        LinearLayout.LayoutParams lp =
                                (LinearLayout.LayoutParams)
                                        icon.getLayoutParams();
                        if (lp.topMargin != extra) {
                            lp.topMargin = extra;
                            icon.setLayoutParams(lp);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static int measureCaption(TextView caption) {
        int spec = View.MeasureSpec.makeMeasureSpec(
                0, View.MeasureSpec.UNSPECIFIED);
        caption.measure(spec, spec);
        return caption.getMeasuredHeight();
    }

    public static void addEntry(final Activity a, LinearLayout list) {
        try {
            final String[] module = pluginModule(a);
            if (module == null) return;

            // Connections made in the plugin, listed directly.
            try {
                String s = a.getSharedPreferences("ftpsftp_plugin", Context.MODE_PRIVATE)
                        .getString("connections", "[]");
                JSONArray arr = new JSONArray(s == null || s.length() == 0 ? "[]" : s);
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject o = arr.optJSONObject(i);
                    if (o == null) continue;
                    final int idx = i;
                    String proto = o.optString("proto", "ftp").toUpperCase();
                    String name = o.optString("name", o.optString("host", ""));
                    String sub = proto + "  " + o.optString("host", "")
                            + (o.optString("share", "").length() > 0
                                    ? "  " + o.optString("share", "") : "");
                    addRow(a, list, name, sub,
                            new Runnable() { public void run() {
                                open(a, module, "onOpenConnection", idx);
                            }},
                            new Runnable() { public void run() {
                                open(a, module, "onMenuConnection", idx);
                            }});
                }
            } catch (Exception ignored) {}

        } catch (Throwable ignored) {}
    }

    // Same form as the other remote rows in remoteConnShow: horizontal,
    // gravity center, padding 10/6dp, folder icon with PC badge in a
    // 40x34dp frame, text column with 12dp left padding, title 17sp,
    // sub 13sp, materialRipple glow, 1dp divider.
    private static void addRow(final Activity a, LinearLayout list,
                               String name, String sub,
                               final Runnable tap, final Runnable longTap) {
        Object dark = getField(a, "darkMode");
        boolean isDark = dark instanceof Boolean && (Boolean) dark;
        int titleColor = isDark ? 0xFFF2F2F2 : 0xFF212121;
        int subColor = isDark ? 0xFFBDBDBD : 0xFF757575;
        int dividerColor = isDark ? 0xFF4C4C4C : 0xFFE0E0E0;

        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(a, 10), dp(a, 6), dp(a, 10), dp(a, 6));
        row.setClickable(true);
        row.setBackground(pressedGlow(a, isDark, 8f));
        row.setClipToOutline(false);

        FrameLayout icon = new FrameLayout(a);
        ImageView folder = new ImageView(a);
        folder.setScaleType(ImageView.ScaleType.FIT_CENTER);
        Object fd = call(a, "remoteDrawable", new Class<?>[]{String.class},
                "ic_file_folder");
        if (fd instanceof Drawable) folder.setImageDrawable((Drawable) fd);
        icon.addView(folder, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        ImageView pc = new ImageView(a);
        pc.setScaleType(ImageView.ScaleType.FIT_CENTER);
        Object pd = call(a, "remoteDrawable", new Class<?>[]{String.class},
                "ic_tile_pc");
        if (pd instanceof Drawable) pc.setImageDrawable((Drawable) pd);
        FrameLayout.LayoutParams pcLp = new FrameLayout.LayoutParams(dp(a, 18), dp(a, 18));
        pcLp.gravity = 0x53;
        icon.addView(pc, pcLp);
        LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        iconLp.width = dp(a, 40);
        iconLp.height = dp(a, 34);
        row.addView(icon, iconLp);

        LinearLayout texts = new LinearLayout(a);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.setPadding(dp(a, 12), 0, 0, 0);
        TextView title = label(a, name, 17f, titleColor);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        texts.addView(title);
        if (sub != null && sub.length() > 0) {
            TextView st = label(a, sub, 13f, subColor);
            st.setSingleLine(true);
            st.setEllipsize(TextUtils.TruncateAt.END);
            texts.addView(st);
        }
        row.addView(texts, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

        final int slop = ViewConfiguration.get(a).getScaledTouchSlop();
        final float[] down = new float[2];
        final boolean[] moved = new boolean[1];
        final boolean[] longFired = new boolean[1];
        row.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View v, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        down[0] = e.getX(); down[1] = e.getY();
                        moved[0] = false; longFired[0] = false;
                        v.setPressed(true);
                        break;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getX() - down[0]) > slop
                                || Math.abs(e.getY() - down[1]) > slop) {
                            moved[0] = true;
                            clearGlow(v);
                        }
                        break;
                    case MotionEvent.ACTION_UP:
                        clearGlow(v);
                        if (!moved[0] && !longFired[0] && tap != null) tap.run();
                        clearGlow(v);
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                    case MotionEvent.ACTION_OUTSIDE:
                        clearGlow(v);
                        return true;
                }
                return false;
            }
        });
        if (longTap != null) {
            row.setLongClickable(true);
            row.setOnLongClickListener(new View.OnLongClickListener() {
                public boolean onLongClick(View v) {
                    if (moved[0]) return false;
                    longFired[0] = true;
                    clearGlow(v);
                    longTap.run();
                    clearGlow(v);
                    return true;
                }
            });
        }
        list.addView(row);
        View divider = new View(a);
        divider.setBackgroundColor(dividerColor);
        divider.setLayoutParams(new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(a, 1)));
        list.addView(divider);
    }

    // "リモートロケーションを追加する" row: when the plugin is ON, offer
    // SMB / FTP / SFTP; otherwise leave the original SMB-only behavior.
    public static void hookAddRow(final Activity a, View row) {
        try {
            final String[] module = pluginModule(a);
            if (module == null) return;
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { showKindChooser(a, module); }
            });
        } catch (Throwable ignored) {}
    }

    private static void showKindChooser(final Activity a, final String[] module) {
        try {
            Object dark = getField(a, "darkMode");
            final boolean isDark = dark instanceof Boolean && (Boolean) dark;
            Object mat = getField(a, "materialMode");
            boolean material = mat instanceof Boolean && (Boolean) mat;
            int bg = isDark ? 0xFF1F1F1F : 0xFFFFFFFF;
            int text = isDark ? 0xFFEEEEEE : 0xFF212121;
            int dividerColor = isDark ? 0xFF4D4D4D : 0xFFE0E0E0;
            int accent = isDark ? 0xFF4DB6AC : 0xFF00796B;
            // Same form as the host choice screens: no root padding, rows
            // are 15sp labels with 16/12dp padding, a 1dp divider between
            // rows, materialRipple glow radius 8. No divider below the
            // last row: the host materialDialog pass adds the 1dp
            // divider above the cancel button, and stacking this one
            // under it made that line twice as thick as the others.
            final LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(0, 0, 0, 0);
            AlertDialog.Builder b = new AlertDialog.Builder(a);
            b.setTitle("リモートロケーションを追加する");
            b.setView(root);
            b.setNegativeButton("キャンセル", null);
            final AlertDialog dlg = b.create();
            applyCenterAnim(a, dlg);
            String[][] kinds = {{"SMB", null}, {"FTP", "ftp"}, {"SFTP", "sftp"}};
            final java.util.List<TextView> kindRows =
                    new java.util.ArrayList<TextView>();
            for (int i = 0; i < kinds.length; i++) {
                final String[] kind = kinds[i];
                TextView r = label(a, kind[0], 15f, text);
                kindRows.add(r);
                r.setSingleLine(true);
                r.setPadding(dp(a, 16), dp(a, 12), dp(a, 16), dp(a, 12));
                r.setClickable(true);
                r.setBackground(pressedGlow(a, isDark, 8f));
                final int slop = ViewConfiguration.get(a).getScaledTouchSlop();
                final float[] down = new float[2];
                final boolean[] moved = new boolean[1];
                r.setOnTouchListener(new View.OnTouchListener() {
                    public boolean onTouch(View v, MotionEvent e) {
                        switch (e.getActionMasked()) {
                            case MotionEvent.ACTION_DOWN:
                                down[0] = e.getX(); down[1] = e.getY(); moved[0] = false;
                                v.setPressed(true);
                                break;
                            case MotionEvent.ACTION_MOVE:
                                if (Math.abs(e.getX() - down[0]) > slop
                                        || Math.abs(e.getY() - down[1]) > slop) {
                                    moved[0] = true;
                                    clearGlow(v);
                                }
                                break;
                            case MotionEvent.ACTION_UP:
                                clearGlow(v);
                                if (!moved[0]) {
                                    // Open the next screen only after this
                                    // window has fully dismissed, so the
                                    // two windows never overlap or shift.
                                    final String proto = kind[1];
                                    dlg.setOnDismissListener(
                                            new DialogInterface.OnDismissListener() {
                                        public void onDismiss(DialogInterface d) {
                                            if (proto == null) {
                                                call(a, "remoteConnAction",
                                                        new Class<?>[]{int.class}, -1);
                                            } else {
                                                openAdd(a, module, proto);
                                            }
                                        }
                                    });
                                    clearGlowTree(root);
                                    dlg.dismiss();
                                }
                                return true;
                            case MotionEvent.ACTION_CANCEL:
                            case MotionEvent.ACTION_OUTSIDE:
                                clearGlow(v);
                                return true;
                        }
                        return false;
                    }
                });
                root.addView(r, new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT));
                if (i < kinds.length - 1) {
                    View divider = new View(a);
                    divider.setBackgroundColor(dividerColor);
                    divider.setLayoutParams(new LinearLayout.LayoutParams(
                            LinearLayout.LayoutParams.MATCH_PARENT, dp(a, 1)));
                    root.addView(divider);
                }
            }
            // Decide shape before showing: background, gravity and host
            // refinement first, then show once with no post-show reshape.
            try {
                GradientDrawable shape = new GradientDrawable();
                shape.setShape(GradientDrawable.RECTANGLE);
                shape.setColor(bg);
                shape.setCornerRadius((material ? 28f : 0f)
                        * a.getResources().getDisplayMetrics().density);
                if (dlg.getWindow() != null) {
                    dlg.getWindow().setBackgroundDrawable(shape);
                    dlg.getWindow().setGravity(android.view.Gravity.CENTER);
                    View decor = dlg.getWindow().getDecorView();
                    if (decor != null) {
                        decor.setBackground(shape);
                        if (material) decor.setClipToOutline(true);
                    }
                }
            } catch (Throwable ignored) {}
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
            dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
                public void onDismiss(DialogInterface d) { clearGlowTree(root); }
            });
            dlg.show();
            // The host materialDialog pass adds the title divider, the
            // divider above the cancel button, and the SMB button frame
            // size, but it can only find the title and button once the
            // dialog is shown. Before show those views do not exist yet,
            // so this screen came out without the dividers and with an
            // oversized cancel frame. Run the same host pass again right
            // after show, then re-apply the center animation and the
            // pressed-only glow so nothing stays lit.
            call(a, "materialDialog", new Class<?>[]{AlertDialog.class}, dlg);
            applyCenterAnim(a, dlg);
            for (TextView r : kindRows) {
                r.setBackground(pressedGlow(a, isDark, 8f));
                clearGlow(r);
            }
            try {
                int titleId = a.getResources().getIdentifier("alertTitle", "id", "android");
                View tv = titleId == 0 ? null : dlg.findViewById(titleId);
                if (tv instanceof TextView) ((TextView) tv).setTextColor(text);
                android.widget.Button btn = dlg.getButton(DialogInterface.BUTTON_NEGATIVE);
                if (btn != null) {
                    btn.setTextColor(accent);
                    // Single glow layer: the host materialDialog
                    // pass already set the foreground glow, same
                    // density and shape as the other buttons. A
                    // background pressed glow on top of it doubled
                    // the density and mismatched the shape.
                    btn.setBackgroundColor(0);
                    clearGlow(btn);
                }
            } catch (Throwable ignored) {}
            clearGlowTree(root);
        } catch (Throwable ignored) {}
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

    private static void openAdd(Activity a, String[] module, String proto) {
        try {
            Object cls = call(a, "loadPluginClass",
                    new Class<?>[]{String[].class}, (Object) module);
            if (!(cls instanceof Class)) throw new Exception("load");
            Method m = ((Class<?>) cls).getMethod("onAddConnection",
                    Activity.class, String.class);
            m.invoke(null, a, proto);
        } catch (Throwable e) {
            Toast.makeText(a,
                    "FTP/SFTPプラグインを開けませんでした。設定→拡張機能→「ファイルから追加」で FtpSftpプラグインのjarを追加し直してください",
                    Toast.LENGTH_LONG).show();
        }
    }

    private static void open(Activity a, String[] module, String method, int idx) {
        try {
            Object cls = call(a, "loadPluginClass",
                    new Class<?>[]{String[].class}, (Object) module);
            if (!(cls instanceof Class)) throw new Exception("load");
            if (idx >= 0) {
                Method m = ((Class<?>) cls).getMethod(method, Activity.class, int.class);
                m.invoke(null, a, idx);
            } else {
                Method m = ((Class<?>) cls).getMethod(method, Activity.class);
                m.invoke(null, a);
            }
        } catch (Throwable e) {
            String msg = "FTP/SFTPプラグインを開けませんでした。設定→拡張機能→「ファイルから追加」で FtpSftpプラグインのjarを追加し直してください";
            Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
        }
    }
}
