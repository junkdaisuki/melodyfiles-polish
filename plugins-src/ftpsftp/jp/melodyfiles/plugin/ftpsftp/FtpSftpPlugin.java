package jp.melodyfiles.plugin.ftpsftp;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.webkit.MimeTypeMap;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Vector;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * FTP/SFTP プラグイン（MelodyFiles 拡張機能、別jar）。
 * ホスト側の約束事:
 *   public static String pluginName() / pluginDesc()
 *   public static String onEnabled(Context) … ONにされた時は有効化だけ
 *   public static void onOpen(Activity) … リモート画面の入口から開く
 * 接続先とパスワード・パスフレーズは端末内だけに保存する。
 * FTPはパッシブモードでバイナリ転送、SFTPは同梱JSchで接続する。
 */
public class FtpSftpPlugin {
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final String PREFS = "ftpsftp_plugin";

    public static String pluginName() { return "FTP/SFTP"; }
    public static String pluginDesc() {
        return "ONにするとFTPとSFTPの接続先を使える。リモート画面の入口からも開ける";
    }
    public static String onEnabled(Context ctx) {
        // Enabling only: do not open any screen here. Connections are
        // added from the host "リモートロケーションを追加する" kind
        // chooser and opened from the remote location list rows.
        return "FTP/SFTPが有効になりました";
    }
    public static void onOpen(Activity a) { showConnections(a); }
    // Direct entry from the host remote location list.
    public static void onOpenConnection(Activity a, int idx) { browse(a, idx, null); }
    public static void onMenuConnection(Activity a, int idx) { connMenu(a, idx); }
    public static void onAddConnection(Activity a, String proto) {
        showEdit(a, -1, proto);
    }
    // After save/delete, refresh the host remote location list so the
    // connection appears there directly; fall back to the plugin list.
    private static void backToHostList(Activity a) {
        try {
            java.lang.reflect.Method m = a.getClass().getDeclaredMethod("remoteConnShow");
            m.setAccessible(true);
            m.invoke(a);
        } catch (Throwable e) { showConnections(a); }
    }

    // ---------- palette (host dark/material) ----------
    private static Boolean readBool(Activity a, String name) {
        try {
            Class<?> c = a.getClass();
            while (c != null) {
                try {
                    Field f = c.getDeclaredField(name);
                    f.setAccessible(true);
                    return Boolean.valueOf(f.getBoolean(a));
                } catch (NoSuchFieldException e) { c = c.getSuperclass(); }
            }
        } catch (Throwable ignored) {}
        return null;
    }
    private static class Pal {
        final boolean dark, material;
        final int bg, text, sub, hint, divider, accent, fieldBg, fieldStroke, radioOff;
        Pal(Activity a) {
            Boolean d = readBool(a, "darkMode");
            if (d != null) dark = d.booleanValue();
            else dark = (a.getResources().getConfiguration().uiMode
                    & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
            Boolean m = readBool(a, "materialMode");
            material = m != null && m.booleanValue();
            if (dark) {
                bg = 0xFF1F1F1F; text = 0xFFEEEEEE; sub = 0xFFBDBDBD; hint = 0xFF9E9E9E;
                divider = 0xFF4D4D4D; accent = 0xFF009688; fieldBg = 0xFF2A2A2A;
                fieldStroke = 0xFF4D4D4D; radioOff = 0xFFBDBDBD;
            } else {
                bg = 0xFFFFFFFF; text = 0xFF212121; sub = 0xFF757575; hint = 0xFF9E9E9E;
                divider = 0xFFE0E0E0; accent = 0xFF009688; fieldBg = 0xFFFFFFFF;
                fieldStroke = 0xFFD0D0D0; radioOff = 0xFF757575;
            }
        }
    }
    private static int dp(Activity a, int v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }
    private static GradientDrawable shape(int color, float radiusDp, Activity a) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.RECTANGLE);
        g.setColor(color);
        g.setCornerRadius(radiusDp * a.getResources().getDisplayMetrics().density);
        return g;
    }
    // Pressed-only glow without ripple expansion: the ripple hotspot
    // kept a grey band over the auth rows after switching. A plain
    // pressed-state shape shows only while pressed and clears at once
    // on release.
    private static StateListDrawable pressedGlow(Activity a, Pal p, float radiusDp) {
        StateListDrawable d = new StateListDrawable();
        d.addState(new int[]{android.R.attr.state_pressed},
                shape(p.dark ? 0x33FFFFFF : 0x22000000, radiusDp, a));
        d.addState(new int[]{}, shape(0x00000000, radiusDp, a));
        return d;
    }
    private static void clearGlow(View v) {
        try {
            v.cancelPendingInputEvents();
            v.setPressed(false);
            if (v.getBackground() != null) {
                v.getBackground().setState(new int[]{});
            }
            if (v.getForeground() != null) {
                v.getForeground().setState(new int[]{});
            }
            v.jumpDrawablesToCurrentState();
            v.invalidate();
        } catch (Throwable ignored) {}
    }
    // Clear every pressed glow in a dialog tree, so nothing stays lit
    // after a switch, a dismiss, or returning to the screen.
    private static void clearGlowTree(View v) {
        if (v == null) return;
        clearGlow(v);
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                clearGlowTree(g.getChildAt(i));
            }
        }
    }
    // Open the next screen only after this window has fully dismissed,
    // so two windows never overlap, shift, or double-draw.
    private static void dismissThen(final AlertDialog d, final Runnable next) {
        clearDialogGlow(d);
        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            public void onDismiss(DialogInterface dialog) {
                clearDialogGlow(d);
                if (next != null) next.run();
            }
        });
        d.dismiss();
    }
    private static void clearDialogGlow(AlertDialog d) {
        try {
            if (d != null && d.getWindow() != null) {
                clearGlowTree(d.getWindow().getDecorView());
            }
        } catch (Throwable ignored) {}
    }
    // No layout-change animation anywhere inside a dialog: switching
    // auth fields must land in one frame, never morph or double-draw.
    private static void noLayoutAnim(View v) {
        try {
            if (v instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) v;
                g.setLayoutTransition(null);
                for (int i = 0; i < g.getChildCount(); i++) {
                    noLayoutAnim(g.getChildAt(i));
                }
            }
        } catch (Throwable ignored) {}
    }
    private static GradientDrawable fieldShape(Activity a, Pal p) {
        GradientDrawable g = shape(p.fieldBg, 8f, a);
        g.setStroke(Math.max(1, dp(a, 1)), p.fieldStroke);
        return g;
    }
    // Same round mark as the host choice screens (RadioMarkDrawable):
    // 24dp, outer ring radius 9/24, inner dot radius 5/24, stroke 2/24.
    private static class RadioMark extends Drawable {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final int onColor, offColor, size;
        private boolean checked;
        RadioMark(int onColor, int offColor, int size) {
            this.onColor = onColor; this.offColor = offColor; this.size = size;
        }
        void setChecked(boolean c) { checked = c; invalidateSelf(); }
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            int w = Math.min(b.width(), b.height());
            if (w <= 0) return;
            float cx = (b.left + b.right) / 2f;
            float cy = (b.top + b.bottom) / 2f;
            float unit = w / 24f;
            paint.setStrokeWidth(2f * unit);
            paint.setStyle(Paint.Style.STROKE);
            paint.setColor(checked ? onColor : offColor);
            canvas.drawCircle(cx, cy, 9f * unit, paint);
            if (checked) {
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(onColor);
                canvas.drawCircle(cx, cy, 5f * unit, paint);
            }
        }
        public void setAlpha(int alpha) { paint.setAlpha(alpha); invalidateSelf(); }
        public void setColorFilter(android.graphics.ColorFilter cf) {
            paint.setColorFilter(cf); invalidateSelf();
        }
        public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
        public int getIntrinsicWidth() { return size; }
        public int getIntrinsicHeight() { return size; }
    }
    private static void styleDialog(AlertDialog dlg, Activity a, Pal p) {
        try {
            if (dlg.getWindow() != null) {
                dlg.getWindow().setBackgroundDrawable(
                        shape(p.bg, p.material ? 28f : 0f, a));
            }
            View decor = dlg.getWindow() == null ? null : dlg.getWindow().getDecorView();
            if (decor != null) {
                decor.setBackground(shape(p.bg, p.material ? 28f : 0f, a));
                if (p.material) decor.setClipToOutline(true);
            }
            int titleId = a.getResources().getIdentifier("alertTitle", "id", "android");
            View t = titleId == 0 ? null : dlg.findViewById(titleId);
            if (t instanceof TextView) ((TextView) t).setTextColor(p.text);
        } catch (Throwable ignored) {}
    }
    // Same open/close form as the host settings and popups: center-pivot
    // scale 0.92 -> 1.0 over 170ms with fade on open, 1.0 -> 0.94 over
    // 140ms with fade on close (host style MF_PopupCenterAnim). The window
    // animation runs for every dismiss route: back button, close buttons,
    // and moving up a folder (dismiss plus the parent dialog opening).
    private static void applyCenterAnim(AlertDialog d, Activity a) {
        try {
            int id = a.getResources().getIdentifier(
                    "MF_PopupCenterAnim", "style", a.getPackageName());
            if (id != 0 && d.getWindow() != null) {
                d.getWindow().setWindowAnimations(id);
            }
        } catch (Throwable ignored) {}
    }
    // Decide the window shape before it is shown: background, center
    // animation, host refinement (title, buttons, fit) and gravity are
    // all set while the dialog is still hidden, so the window never
    // shifts or reshapes after appearing. Button glow is pressed-state
    // only (no ripple), so nothing stays lit after release or dismiss.
    private static AlertDialog showStyled(AlertDialog.Builder b, Activity a, Pal p) {
        return showStyled(b, a, p, false);
    }
    // refineAfterShow: the host materialDialog pass adds the title
    // divider, the divider above the buttons, and the SMB button frame
    // size, but it can only find the title and buttons once the dialog
    // is shown. Before show those views do not exist yet, so the edit
    // screen came out without the dividers and with oversized button
    // frames. Running the same host pass again right after show (then
    // re-applying the center animation and pressed-only glow) matches
    // the SMB add screen exactly.
    private static AlertDialog showStyled(AlertDialog.Builder b, Activity a, Pal p,
                                          boolean refineAfterShow) {
        AlertDialog d = b.create();
        applyCenterAnim(d, a);
        styleDialog(d, a, p);
        try {
            if (d.getWindow() != null) {
                d.getWindow().setGravity(android.view.Gravity.CENTER);
            }
        } catch (Throwable ignored) {}
        try {
            Method m = a.getClass().getDeclaredMethod("materialDialog", AlertDialog.class);
            m.setAccessible(true);
            m.invoke(a, d);
        } catch (Throwable ignored) {}
        applyCenterAnim(d, a);
        styleDialog(d, a, p);
        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            public void onDismiss(DialogInterface dialog) {
                clearDialogGlow((AlertDialog) dialog);
            }
        });
        d.show();
        if (refineAfterShow) {
            try {
                Method m = a.getClass().getDeclaredMethod(
                        "materialDialog", AlertDialog.class);
                m.setAccessible(true);
                m.invoke(a, d);
            } catch (Throwable ignored) {}
            applyCenterAnim(d, a);
            styleDialog(d, a, p);
        }
        // Only non-geometry touches after show: button color and
        // pressed-only glow. No size, padding or layout changes here.
        try {
            int[] ids = {DialogInterface.BUTTON_POSITIVE, DialogInterface.BUTTON_NEGATIVE,
                    DialogInterface.BUTTON_NEUTRAL};
            for (int id : ids) {
                android.widget.Button btn = d.getButton(id);
                if (btn != null) {
                    // Cancel/close stay white in dark mode (readable
                    // dark text in light mode); only the positive
                    // action carries the accent colour.
                    btn.setTextColor(id == DialogInterface.BUTTON_POSITIVE
                            ? p.accent : p.text);
                    // Single glow layer: the host materialDialog
                    // pass already set the foreground glow, same
                    // density and shape as the other buttons. A
                    // background pressed glow on top of it doubled
                    // the density and mismatched the shape.
                    btn.setBackgroundColor(0);
                    clearGlow(btn);
                }
            }
            int titleId = a.getResources().getIdentifier("alertTitle", "id", "android");
            View t = titleId == 0 ? null : d.findViewById(titleId);
            if (t instanceof TextView) ((TextView) t).setTextColor(p.text);
        } catch (Throwable ignored) {}
        clearDialogGlow(d);
        return d;
    }

    // Slight-swipe guard: a tap that moves past touch slop does not fire.
    private static void guardClick(final View v, final Runnable action) {
        final int slop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
        final float[] down = new float[2];
        final boolean[] moved = new boolean[1];
        v.setClickable(true);
        v.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        down[0] = e.getX(); down[1] = e.getY(); moved[0] = false;
                        view.setPressed(true);
                        break;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getX() - down[0]) > slop
                                || Math.abs(e.getY() - down[1]) > slop) {
                            moved[0] = true;
                            clearGlow(view);
                        }
                        break;
                    case MotionEvent.ACTION_UP:
                        clearGlow(view);
                        if (!moved[0]) action.run();
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                    case MotionEvent.ACTION_OUTSIDE:
                        clearGlow(view);
                        return true;
                }
                return false;
            }
        });
    }
    private static void guardLongClick(final View v, final Runnable action) {
        v.setLongClickable(true);
        v.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View view) { action.run(); return true; }
        });
    }

    private static TextView label(Activity a, Pal p, String s, float size, int color) {
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setSingleLine(false);
        return t;
    }
    private static LinearLayout column(Activity a, int padDp) {
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(a, padDp);
        root.setPadding(pad, dp(a, 8), pad, dp(a, 8));
        return root;
    }
    private static ScrollView scroll(Activity a, View v) {
        ScrollView s = new ScrollView(a);
        s.addView(v);
        return s;
    }
    private static View divider(Activity a, Pal p) {
        View v = new View(a);
        v.setBackgroundColor(p.divider);
        v.setLayoutParams(new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(a, 1)));
        return v;
    }
    private static LinearLayout row(Activity a, Pal p, String main, String sub) {
        LinearLayout r = new LinearLayout(a);
        r.setOrientation(LinearLayout.VERTICAL);
        r.setPadding(dp(a, 16), dp(a, 12), dp(a, 16), dp(a, 12));
        r.setBackground(pressedGlow(a, p, 8f));
        TextView t = label(a, p, main, 15f, p.text);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        r.addView(t);
        if (sub != null && sub.length() > 0) {
            TextView s = label(a, p, sub, 13f, p.sub);
            s.setSingleLine(true);
            s.setEllipsize(android.text.TextUtils.TruncateAt.END);
            r.addView(s);
        }
        return r;
    }
    private static void toast(final Activity a, final String msg) {
        UI.post(new Runnable() { public void run() {
            Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
        }});
    }
    private static String errText(Exception e) {
        String m = e == null ? null : e.getMessage();
        return (m == null || m.length() == 0) ? String.valueOf(e) : m;
    }

    // ---------- connection storage ----------
    private static JSONArray loadConns(Activity a) {
        try {
            migrate(a);
            String s = a.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .getString("connections", "[]");
            return new JSONArray(s == null || s.length() == 0 ? "[]" : s);
        } catch (Exception e) { return new JSONArray(); }
    }
    private static void saveConns(Activity a, JSONArray arr) {
        a.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                .putString("connections", arr.toString()).apply();
    }
    // Move v168 built-in FTP/SFTP entries out of the SMB list into this plugin.
    private static void migrate(Activity a) {
        SharedPreferences sp = a.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        if (sp.getBoolean("migrated", false)) return;
        try {
            SharedPreferences remote = a.getSharedPreferences("remote_smb", Context.MODE_PRIVATE);
            String s = remote.getString("connections", "[]");
            JSONArray arr = new JSONArray(s == null || s.length() == 0 ? "[]" : s);
            JSONArray keep = new JSONArray();
            JSONArray mine = new JSONArray(sp.getString("connections", "[]"));
            boolean moved = false;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                String proto = o.optString("proto", "smb");
                if ("ftp".equals(proto) || "sftp".equals(proto)) {
                    mine.put(o); moved = true;
                } else keep.put(o);
            }
            if (moved) remote.edit().putString("connections", keep.toString()).apply();
            sp.edit().putString("connections", mine.toString())
                    .putBoolean("migrated", true).apply();
        } catch (Exception e) {
            sp.edit().putBoolean("migrated", true).apply();
        }
    }

    // ---------- connection list ----------
    public static void showConnections(final Activity a) {
        final Pal p = new Pal(a);
        final JSONArray arr = loadConns(a);
        LinearLayout root = column(a, 8);
        if (arr.length() == 0) {
            TextView t = label(a, p, "接続先がありません。「追加」から作ってください", 15f, p.sub);
            t.setPadding(dp(a, 12), dp(a, 12), dp(a, 12), dp(a, 12));
            root.addView(t);
        }
        for (int i = 0; i < arr.length(); i++) {
            final int idx = i;
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            String proto = o.optString("proto", "ftp").toUpperCase();
            String name = o.optString("name", o.optString("host", ""));
            String sub = proto + "  " + o.optString("host", "")
                    + (o.optString("share", "").length() > 0
                            ? "  " + o.optString("share", "") : "");
            LinearLayout r = row(a, p, name, sub);
            guardClick(r, new Runnable() { public void run() { browse(a, idx, null); } });
            guardLongClick(r, new Runnable() { public void run() { connMenu(a, idx); } });
            root.addView(r);
            root.addView(divider(a, p));
        }
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle("FTP/SFTP 接続先");
        b.setView(scroll(a, root));
        b.setPositiveButton("追加", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) { showKindChoice(a); }
        });
        b.setNegativeButton("閉じる", null);
        showStyled(b, a, p);
    }
    private static void connMenu(final Activity a, final int idx) {
        final Pal p = new Pal(a);
        JSONArray arr = loadConns(a);
        JSONObject o = arr.optJSONObject(idx);
        String name = o == null ? "" : o.optString("name", "");
        LinearLayout root = column(a, 8);
        LinearLayout edit = row(a, p, "編集", null);
        LinearLayout del = row(a, p, "削除", null);
        root.addView(edit); root.addView(divider(a, p)); root.addView(del);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle(name);
        b.setView(root);
        b.setNegativeButton("閉じる", null);
        final AlertDialog dlg = showStyled(b, a, p);
        guardClick(edit, new Runnable() { public void run() {
            dismissThen(dlg, new Runnable() { public void run() { showEdit(a, idx); } });
        }});
        guardClick(del, new Runnable() { public void run() {
            dlg.dismiss();
            JSONArray arr2 = loadConns(a);
            JSONArray out = new JSONArray();
            for (int i = 0; i < arr2.length(); i++) if (i != idx) out.put(arr2.opt(i));
            saveConns(a, out);
            toast(a, "削除しました");
            backToHostList(a);
        }});
    }

    // ---------- connection edit ----------
    // Same form as the host SMB connection edit (remoteField): label
    // 13sp (15sp in material), top margin 12dp (8dp material), bottom
    // 4dp, side margins 16dp in material; field 15sp, corner 8dp,
    // 1dp stroke, material height 34dp with 16/0 padding and no font
    // padding, otherwise 0/8 padding inside the 20dp root padding.
    private static LinearLayout.LayoutParams labelParams(Activity a, Pal p) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        if (p.material) {
            lp.leftMargin = dp(a, 16); lp.rightMargin = dp(a, 16);
            lp.topMargin = dp(a, 8); lp.bottomMargin = dp(a, 4);
        } else {
            lp.topMargin = dp(a, 12); lp.bottomMargin = dp(a, 4);
        }
        return lp;
    }
    private static TextView fieldLabel(Activity a, Pal p, LinearLayout parent,
                                       String labelText) {
        TextView t = label(a, p, labelText, p.material ? 15f : 13f, p.sub);
        parent.addView(t, labelParams(a, p));
        return t;
    }
    private static EditText field(Activity a, Pal p, LinearLayout parent, String labelText,
                                  String hint, String value, int inputType) {
        fieldLabel(a, p, parent, labelText);
        EditText e = new EditText(a);
        e.setId(View.generateViewId());
        e.setEnabled(true);
        e.setFocusable(true);
        e.setFocusableInTouchMode(true);
        e.setClickable(true);
        e.setLongClickable(true);
        e.setCursorVisible(true);
        e.setText(value == null ? "" : value);
        e.setHint(hint);
        e.setHintTextColor(p.hint);
        e.setTextColor(p.text);
        e.setTextSize(15f);
        e.setSingleLine(true);
        e.setInputType(inputType);
        e.setBackground(fieldShape(a, p));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        if (p.material) {
            lp.leftMargin = dp(a, 16); lp.rightMargin = dp(a, 16);
            lp.height = dp(a, 34);
            e.setHeight(dp(a, 34));
            e.setMinimumHeight(dp(a, 34));
            e.setPadding(dp(a, 16), 0, dp(a, 16), 0);
            e.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            e.setIncludeFontPadding(false);
            e.setForeground(pressedGlow(a, p, 8f));
        } else {
            e.setPadding(0, dp(a, 8), 0, dp(a, 8));
        }
        // Same tap-to-type form as the host SMB fields: a tap that
        // does not move past touch slop takes focus and shows the
        // keyboard explicitly. The earlier form cleared the glow
        // with cancelPendingInputEvents on ACTION_UP, before the
        // field itself handled the tap, which cancelled the pending
        // focus/click handling and left the field untypable; the
        // host SMB fields never did that. Moving past slop only
        // clears the pressed state, without cancelling input.
        final int slop = ViewConfiguration.get(a).getScaledTouchSlop();
        final float[] down = new float[2];
        final boolean[] moved = new boolean[1];
        e.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View v, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        down[0] = ev.getX(); down[1] = ev.getY();
                        moved[0] = false;
                        break;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(ev.getX() - down[0]) > slop
                                || Math.abs(ev.getY() - down[1]) > slop) {
                            moved[0] = true;
                            v.setPressed(false);
                        }
                        break;
                    case MotionEvent.ACTION_UP:
                        v.setPressed(false);
                        if (!moved[0]) {
                            v.requestFocus();
                            try {
                                InputMethodManager imm =
                                        (InputMethodManager) a.getSystemService(
                                                Context.INPUT_METHOD_SERVICE);
                                if (imm != null) imm.showSoftInput(v, 0);
                            } catch (Throwable ignored) {}
                        }
                        break;
                    case MotionEvent.ACTION_CANCEL:
                    case MotionEvent.ACTION_OUTSIDE:
                        v.setPressed(false);
                        break;
                }
                return false;
            }
        });
        parent.addView(e, lp);
        return e;
    }
    // Host choice rows: 15sp label, 16/12dp padding, 24dp round mark,
    // 12dp compound padding, ripple radius 8, slight-swipe guard.
    // Returns a one-element holder with the selected index.
    private static int[] choiceGroup(final Activity a, final Pal p, LinearLayout parent,
                                     String labelText, String[] items, int checked,
                                     final Runnable onChange) {
        fieldLabel(a, p, parent, labelText);
        final int[] selected = new int[]{checked};
        final TextView[] rows = new TextView[items.length];
        final RadioMark[] marks = new RadioMark[items.length];
        for (int i = 0; i < items.length; i++) {
            final int idx = i;
            TextView r = label(a, p, items[i], 15f, p.text);
            r.setSingleLine(true);
            r.setPadding(0, dp(a, 12), 0, dp(a, 12));
            marks[i] = new RadioMark(p.accent, p.radioOff, dp(a, 24));
            marks[i].setChecked(i == checked);
            r.setCompoundDrawablesWithIntrinsicBounds(marks[i], null, null, null);
            r.setCompoundDrawablePadding(dp(a, 12));
            r.setBackground(pressedGlow(a, p, 8f));
            rows[i] = r;
            guardClick(r, new Runnable() { public void run() {
                for (int j = 0; j < rows.length; j++) clearGlow(rows[j]);
                if (selected[0] == idx) return;
                selected[0] = idx;
                for (int j = 0; j < marks.length; j++) {
                    marks[j].setChecked(j == idx);
                    clearGlow(rows[j]);
                }
                if (onChange != null) onChange.run();
                for (int j = 0; j < rows.length; j++) clearGlow(rows[j]);
            }});
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            if (p.material) {
                rlp.leftMargin = dp(a, 16); rlp.rightMargin = dp(a, 16);
            }
            parent.addView(r, rlp);
        }
        return selected;
    }
    private static LinearLayout box(Activity a, LinearLayout parent) {
        LinearLayout b = new LinearLayout(a);
        b.setOrientation(LinearLayout.VERTICAL);
        parent.addView(b);
        return b;
    }
    private static String text(EditText e) {
        return e.getText() == null ? "" : e.getText().toString().trim();
    }
    // Lock the whole dialog window height to the anonymous form (no
    // credential fields). Fixing only the ScrollView height did not
    // hold on device: AlertDialog installs the custom view with
    // MATCH_PARENT layout params and the window height wraps the
    // content, so taller auth forms grew the window and switching
    // auth moved its top and bottom edges. Here the scroll height is
    // re-applied after install and the window itself gets an exact
    // height measured from the anonymous form; switching auth only
    // re-asserts that same height, so the window never shifts and
    // taller forms scroll inside.
    private static void lockEditWindow(Activity a, AlertDialog dlg,
                                       ScrollView scroll, int fixedScrollH,
                                       int[] fixedWindowH) {
        try {
            if (scroll != null) {
                ViewGroup.LayoutParams lp = scroll.getLayoutParams();
                if (lp == null) {
                    lp = new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, fixedScrollH);
                }
                lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                lp.height = fixedScrollH;
                scroll.setLayoutParams(lp);
                scroll.setFillViewport(true);
            }
            if (dlg == null) return;
            Window win = dlg.getWindow();
            if (win == null) return;
            int displayW = a.getResources().getDisplayMetrics().widthPixels;
            int displayH = a.getResources().getDisplayMetrics().heightPixels;
            if (fixedWindowH[0] <= 0) {
                View decor = win.getDecorView();
                decor.measure(
                        View.MeasureSpec.makeMeasureSpec(
                                displayW, View.MeasureSpec.AT_MOST),
                        View.MeasureSpec.makeMeasureSpec(
                                displayH, View.MeasureSpec.AT_MOST));
                int h = decor.getMeasuredHeight();
                if (h <= fixedScrollH) h = fixedScrollH + dp(a, 120);
                fixedWindowH[0] = Math.min(h, displayH);
            }
            WindowManager.LayoutParams attrs = win.getAttributes();
            win.setGravity(Gravity.CENTER);
            win.setLayout(attrs.width, fixedWindowH[0]);
        } catch (Throwable ignored) {}
    }

    public static void showEdit(final Activity a, final int index) {
        showEdit(a, index, null);
    }
    // The kind is chosen before this screen (host add chooser, or the
    // plugin kind choice from the connection list); there is no kind
    // switch inside. Editing keeps the saved kind.
    public static void showEdit(final Activity a, final int index,
                                final String presetProto) {
        final Pal p = new Pal(a);
        JSONArray arr = loadConns(a);
        final JSONObject cur = (index >= 0 && index < arr.length())
                ? arr.optJSONObject(index) : null;
        final String proto = cur == null
                ? ("sftp".equals(presetProto) ? "sftp" : "ftp")
                : ("sftp".equals(cur.optString("proto", "ftp")) ? "sftp" : "ftp");
        final boolean sftp = "sftp".equals(proto);
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        if (p.material) root.setPadding(0, 0, 0, 0);
        else root.setPadding(dp(a, 20), dp(a, 4), dp(a, 20), dp(a, 8));
        final EditText name = field(a, p, root, "名前", "例: 自宅PC",
                cur == null ? "" : cur.optString("name", ""), InputType.TYPE_CLASS_TEXT);
        final EditText host = field(a, p, root, "ホスト", "例: 192.168.1.10",
                cur == null ? "" : cur.optString("host", ""), InputType.TYPE_CLASS_TEXT);
        int curPort = cur == null ? 0 : cur.optInt("port", 0);
        final EditText port = field(a, p, root, "ポート", sftp ? "22" : "21",
                String.valueOf(curPort > 0 ? curPort : (sftp ? 22 : 21)),
                InputType.TYPE_CLASS_NUMBER);
        final EditText share = field(a, p, root, "開始フォルダ", "例: /home/user",
                cur == null ? "" : cur.optString("share", ""), InputType.TYPE_CLASS_TEXT);
        String curAuth = cur == null ? "pass" : cur.optString("auth", "pass");
        // Only the auth choices for the chosen kind are shown.
        final String[] authItems = sftp
                ? new String[]{"パスワード認証", "鍵認証"}
                : new String[]{"パスワード認証", "匿名"};
        final String[] authValues = sftp
                ? new String[]{"pass", "key"}
                : new String[]{"pass", "anon"};
        int checkedAuth = 0;
        for (int i = 0; i < authValues.length; i++) {
            if (authValues[i].equals(curAuth)) checkedAuth = i;
        }
        // Auth rows sit between the start folder and the credential fields.
        final Runnable[] refreshRef = new Runnable[1];
        final int[] authSel = choiceGroup(a, p, root, "認証方法",
                authItems, checkedAuth, new Runnable() {
            public void run() { if (refreshRef[0] != null) refreshRef[0].run(); }
        });
        final LinearLayout userBox = box(a, root);
        final LinearLayout passBox = box(a, root);
        final LinearLayout keyBox = box(a, root);
        final LinearLayout phraseBox = box(a, root);
        final EditText user = field(a, p, userBox, "ユーザー名", "空欄でも可",
                cur == null ? "" : cur.optString("user", ""), InputType.TYPE_CLASS_TEXT);
        final EditText pass = field(a, p, passBox, "パスワード",
                cur == null ? "アカウントのパスワード" : "保存済みは空欄で維持",
                "", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        final EditText key = field(a, p, keyBox, "秘密鍵ファイルの場所",
                "例: /storage/emulated/0/Download/id_ed25519",
                cur == null ? "" : cur.optString("key", ""), InputType.TYPE_CLASS_TEXT);
        final EditText phrase = field(a, p, phraseBox, "パスフレーズ",
                cur == null ? "必要な場合だけ" : "保存済みは空欄で維持",
                "", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);

        // Initial form snapshot: save stays grey and disabled until
        // something actually changes (and the required fields are
        // present), and goes back to grey when the form returns to
        // its initial values. Same form as the SMB edit screen.
        final String initialAuth = authValues[checkedAuth];
        final String[] initial = new String[]{
                text(name), text(host), text(port), text(share),
                text(user), text(pass), text(key), text(phrase)};
        final EditText[] formFields = new EditText[]{
                name, host, port, share, user, pass, key, phrase};
        final Runnable[] saveStateRef = new Runnable[1];
        final AlertDialog[] dlgRef = new AlertDialog[1];
        final ScrollView[] scrollRef = new ScrollView[1];
        final int[] fixedWindowH = new int[1];
        final int[] fixedScrollHRef = new int[1];
        // Fixed window size: the form with no credential fields (the
        // FTP anonymous form). Switching auth never changes the window
        // size or position; taller auth forms scroll inside instead.
        final Runnable applyAuthVisibility = new Runnable() {
            public void run() {
                String au = authValues[authSel[0]];
                userBox.setVisibility("anon".equals(au) ? View.GONE : View.VISIBLE);
                passBox.setVisibility("pass".equals(au) ? View.VISIBLE : View.GONE);
                keyBox.setVisibility("key".equals(au) ? View.VISIBLE : View.GONE);
                phraseBox.setVisibility("key".equals(au) ? View.VISIBLE : View.GONE);
            }
        };
        final Runnable refresh = new Runnable() {
            public void run() {
                // One-frame switch: visibility and glow clearing only.
                // No height fit, no window layout change, so the window
                // never shifts, stretches or double-draws.
                noLayoutAnim(root);
                if (scrollRef[0] != null) noLayoutAnim(scrollRef[0]);
                // First call runs while the credential boxes are still
                // hidden, so the window height is measured from the
                // anonymous form; later switches re-assert it unchanged.
                lockEditWindow(a, dlgRef[0], scrollRef[0],
                        fixedScrollHRef[0], fixedWindowH);
                applyAuthVisibility.run();
                lockEditWindow(a, dlgRef[0], scrollRef[0],
                        fixedScrollHRef[0], fixedWindowH);
                clearGlowTree(root);
                if (dlgRef[0] != null) clearDialogGlow(dlgRef[0]);
                if (saveStateRef[0] != null) saveStateRef[0].run();
                root.requestLayout();
                root.invalidate();
            }
        };
        refreshRef[0] = refresh;
        if (p.material) {
            View divider = divider(a, p);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, 1);
            dlp.topMargin = dp(a, 16);
            root.addView(divider, dlp);
        }
        // Measure the anonymous form (all credential boxes gone,
        // divider included) and lock the scroll height to it. The
        // whole window height is locked from this form after the
        // dialog is shown (see lockEditWindow), because the custom
        // view layout params set here are replaced on install.
        userBox.setVisibility(View.GONE);
        passBox.setVisibility(View.GONE);
        keyBox.setVisibility(View.GONE);
        phraseBox.setVisibility(View.GONE);
        int displayW = a.getResources().getDisplayMetrics().widthPixels;
        int displayH = a.getResources().getDisplayMetrics().heightPixels;
        root.measure(
                View.MeasureSpec.makeMeasureSpec(displayW, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        final int fixedScrollH = Math.min(root.getMeasuredHeight(),
                (int) (displayH * 0.72f));
        fixedScrollHRef[0] = fixedScrollH;

        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle((sftp ? "SFTP" : "FTP") + "接続先を" + (index >= 0 ? "編集" : "追加"));
        scrollRef[0] = scroll(a, root);
        scrollRef[0].setFillViewport(true);
        // Anonymous-form height, decided before showing; the host fit
        // inside showStyled measures this same fixed height.
        userBox.setVisibility(View.GONE);
        passBox.setVisibility(View.GONE);
        keyBox.setVisibility(View.GONE);
        phraseBox.setVisibility(View.GONE);
        scrollRef[0].setLayoutParams(new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, fixedScrollH));
        b.setView(scrollRef[0]);
        b.setPositiveButton("保存", null);
        b.setNegativeButton("キャンセル", null);
        final AlertDialog dlg = showStyled(b, a, p, true);
        dlgRef[0] = dlg;
        noLayoutAnim(root);
        if (scrollRef[0] != null) noLayoutAnim(scrollRef[0]);
        try {
            if (dlg.getWindow() != null) {
                noLayoutAnim(dlg.getWindow().getDecorView());
            }
        } catch (Throwable ignored) {}
        // Restore the selected auth fields inside the fixed window;
        // visibility only, no resize.
        refresh.run();
        clearDialogGlow(dlg);
        dlg.getButton(DialogInterface.BUTTON_POSITIVE).setOnClickListener(
                new View.OnClickListener() {
            public void onClick(View v) {
                if (save(a, index, cur, proto, authValues[authSel[0]], name, host,
                        port, share, user, pass, key, phrase)) {
                    dlg.dismiss();
                    backToHostList(a);
                }
            }
        });
        final android.widget.Button saveBtn =
                dlg.getButton(DialogInterface.BUTTON_POSITIVE);
        final android.widget.Button cancelBtn =
                dlg.getButton(DialogInterface.BUTTON_NEGATIVE);
        if (cancelBtn != null) cancelBtn.setTextColor(p.text);
        final Runnable updateSaveState = new Runnable() {
            public void run() {
                if (saveBtn == null) return;
                boolean changed = !authValues[authSel[0]].equals(initialAuth);
                for (int i = 0; i < formFields.length; i++) {
                    if (!text(formFields[i]).equals(initial[i])) {
                        changed = true;
                        break;
                    }
                }
                boolean valid = text(name).length() > 0
                        && text(host).length() > 0
                        && (!"key".equals(authValues[authSel[0]])
                                || text(key).length() > 0);
                boolean enabled = changed && valid;
                saveBtn.setEnabled(enabled);
                saveBtn.setTextColor(enabled ? p.accent
                        : (p.dark ? 0xFF757575 : 0xFFBDBDBD));
                saveBtn.setAlpha(enabled ? 1f : 0.6f);
            }
        };
        saveStateRef[0] = updateSaveState;
        TextWatcher watcher = new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int start,
                                          int count, int after) {}
            public void onTextChanged(CharSequence s, int start,
                                      int before, int count) {}
            public void afterTextChanged(Editable s) {
                updateSaveState.run();
            }
        };
        for (EditText f : formFields) f.addTextChangedListener(watcher);
        updateSaveState.run();
    }
    // Kind choice from the plugin connection list, same row form as the
    // host choice screens; the edit screen itself has no kind switch.
    private static void showKindChoice(final Activity a) {
        final Pal p = new Pal(a);
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(0, 0, 0, 0);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle("接続先を追加");
        b.setView(root);
        b.setNegativeButton("キャンセル", null);
        final AlertDialog dlg = showStyled(b, a, p);
        String[][] kinds = {{"FTP", "ftp"}, {"SFTP", "sftp"}};
        for (final String[] kind : kinds) {
            TextView r = label(a, p, kind[0], 15f, p.text);
            r.setSingleLine(true);
            r.setPadding(dp(a, 16), dp(a, 12), dp(a, 16), dp(a, 12));
            r.setBackground(pressedGlow(a, p, 8f));
            guardClick(r, new Runnable() { public void run() {
                dismissThen(dlg, new Runnable() { public void run() { showEdit(a, -1, kind[1]); } });
            }});
            root.addView(r, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT));
            root.addView(divider(a, p));
        }
    }
    private static boolean save(Activity a, int index, JSONObject existing, String proto,
                                String auth, EditText name, EditText host, EditText port,
                                EditText share, EditText user, EditText pass,
                                EditText key, EditText phrase) {
        try {
            if (text(name).length() == 0 || text(host).length() == 0) {
                toast(a, "名前とホストを入れてください");
                return false;
            }
            if ("key".equals(auth) && text(key).length() == 0) {
                toast(a, "秘密鍵ファイルの場所を入れてください");
                return false;
            }
            int portNum = 0;
            try { portNum = Integer.parseInt(text(port)); } catch (Exception ignored) {}
            if (portNum <= 0) portNum = "ftp".equals(proto) ? 21 : 22;
            JSONObject o = new JSONObject();
            o.put("name", text(name));
            o.put("host", text(host));
            o.put("share", text(share));
            o.put("user", "anon".equals(auth) ? "" : text(user));
            String pw = text(pass);
            if (pw.length() == 0 && existing != null) pw = existing.optString("pass", "");
            o.put("pass", "pass".equals(auth) ? pw : "");
            o.put("proto", proto);
            o.put("port", portNum);
            o.put("auth", auth);
            o.put("key", "key".equals(auth) ? text(key) : "");
            String ph = text(phrase);
            if (ph.length() == 0 && existing != null) ph = existing.optString("phrase", "");
            o.put("phrase", "key".equals(auth) ? ph : "");
            JSONArray arr = loadConns(a);
            if (index >= 0 && index < arr.length()) arr.put(index, o);
            else arr.put(o);
            saveConns(a, arr);
            toast(a, "保存しました");
            return true;
        } catch (Exception e) {
            toast(a, "保存できませんでした: " + errText(e));
            return false;
        }
    }

    // ---------- browsing ----------
    private static String joinPath(String base, String name) {
        if (base == null || base.length() == 0 || "/".equals(base)) return "/" + name;
        return base.endsWith("/") ? base + name : base + "/" + name;
    }
    private static String parentPath(String path) {
        if (path == null || "/".equals(path)) return "/";
        int i = path.lastIndexOf('/');
        return i <= 0 ? "/" : path.substring(0, i);
    }
    private static Client clientFor(Activity a, JSONObject o) {
        String proto = o.optString("proto", "ftp");
        int port = o.optInt("port", "ftp".equals(proto) ? 21 : 22);
        if (port <= 0) port = "ftp".equals(proto) ? 21 : 22;
        if ("sftp".equals(proto)) {
            return new SftpClient(o.optString("host", ""), port, o.optString("user", ""),
                    o.optString("pass", ""), o.optString("auth", "pass"),
                    o.optString("key", ""), o.optString("phrase", ""));
        }
        return new FtpClient(o.optString("host", ""), port, o.optString("user", ""),
                o.optString("pass", ""), o.optString("auth", "pass"));
    }
    private interface Work { void run(Client c) throws Exception; }
    private static void withClient(final Activity a, final int idx, final Work work,
                                   final Runnable after) {
        new Thread(new Runnable() { public void run() {
            JSONArray arr = loadConns(a);
            JSONObject o = arr.optJSONObject(idx);
            if (o == null) { toast(a, "接続先がありません"); return; }
            Client c = clientFor(a, o);
            try {
                c.connect();
                work.run(c);
            } catch (Exception e) {
                toast(a, "失敗しました: " + errText(e));
            } finally {
                c.close();
                if (after != null) UI.post(after);
            }
        }}).start();
    }

    public static void browse(final Activity a, final int idx, final String pathArg) {
        final JSONArray arr = loadConns(a);
        final JSONObject o = arr.optJSONObject(idx);
        if (o == null) { toast(a, "接続先がありません"); return; }
        final String start = o.optString("share", "").trim();
        final String path = pathArg != null ? pathArg
                : (start.length() == 0 ? "/" : (start.startsWith("/") ? start : "/" + start));
        toast(a, "読み込み中…");
        withClient(a, idx, new Work() {
            public void run(Client c) throws Exception {
                String[][] list = c.list(path);
                final List<Integer> order = new ArrayList<>();
                for (int i = 0; i < list[0].length; i++) order.add(i);
                final String[] names = list[0], dirs = list[1], sizes = list[2];
                Collections.sort(order, new Comparator<Integer>() {
                    public int compare(Integer x, Integer y) {
                        boolean dx = "1".equals(dirs[x]), dy = "1".equals(dirs[y]);
                        if (dx != dy) return dx ? -1 : 1;
                        return names[x].compareToIgnoreCase(names[y]);
                    }
                });
                UI.post(new Runnable() { public void run() {
                    showBrowse(a, idx, path, names, dirs, sizes, order);
                }});
            }
        }, null);
    }
    private static String sizeText(String s) {
        try {
            long n = Long.parseLong(s);
            if (n < 1024) return n + " B";
            if (n < 1024 * 1024) return (n / 1024) + " KB";
            return String.format(java.util.Locale.US, "%.1f MB", n / 1048576.0);
        } catch (Exception e) { return ""; }
    }
    private static void showBrowse(final Activity a, final int idx, final String path,
                                   final String[] names, final String[] dirs,
                                   final String[] sizes, List<Integer> order) {
        final Pal p = new Pal(a);
        LinearLayout root = column(a, 8);
        if (order.isEmpty()) {
            TextView t = label(a, p, "空のフォルダです", 15f, p.sub);
            t.setPadding(dp(a, 12), dp(a, 12), dp(a, 12), dp(a, 12));
            root.addView(t);
        }
        for (final int i : order) {
            boolean dir = "1".equals(dirs[i]);
            LinearLayout r = row(a, p, (dir ? "📁 " : "") + names[i],
                    dir ? "フォルダ" : sizeText(sizes[i]));
            final String child = joinPath(path, names[i]);
            if (dir) {
                guardClick(r, new Runnable() { public void run() { browse(a, idx, child); } });
            } else {
                guardClick(r, new Runnable() { public void run() {
                    fileMenu(a, idx, path, names[i], false);
                }});
            }
            guardLongClick(r, new Runnable() { public void run() {
                fileMenu(a, idx, path, names[i], dir);
            }});
            root.addView(r);
            root.addView(divider(a, p));
        }
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle(path);
        b.setView(scroll(a, root));
        b.setPositiveButton("新規作成", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) { createMenu(a, idx, path); }
        });
        b.setNeutralButton("アップロード", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) {
                pickLocal(a, idx, path, new File(
                        Environment.getExternalStoragePublicDirectory(
                                Environment.DIRECTORY_DOWNLOADS).getAbsolutePath()));
            }
        });
        b.setNegativeButton("/".equals(path) ? "閉じる" : "上へ",
                new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) {
                if (!"/".equals(path)) browse(a, idx, parentPath(path));
            }
        });
        showStyled(b, a, p);
    }
    private static void fileMenu(final Activity a, final int idx, final String path,
                                 final String name, final boolean dir) {
        final Pal p = new Pal(a);
        final String child = joinPath(path, name);
        LinearLayout root = column(a, 8);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle(name);
        b.setView(root);
        b.setNegativeButton("閉じる", null);
        final AlertDialog dlg = showStyled(b, a, p);
        if (!dir) {
            LinearLayout open = row(a, p, "開く", null);
            LinearLayout dl = row(a, p, "ダウンロード", null);
            root.addView(open); root.addView(divider(a, p));
            root.addView(dl); root.addView(divider(a, p));
            guardClick(open, new Runnable() { public void run() {
                dlg.dismiss(); download(a, idx, child, name, true);
            }});
            guardClick(dl, new Runnable() { public void run() {
                dlg.dismiss(); download(a, idx, child, name, false);
            }});
        }
        LinearLayout ren = row(a, p, "名前変更", null);
        LinearLayout del = row(a, p, "削除", null);
        root.addView(ren); root.addView(divider(a, p)); root.addView(del);
        guardClick(ren, new Runnable() { public void run() {
            dismissThen(dlg, new Runnable() { public void run() { renameDialog(a, idx, path, name); } });
        }});
        guardClick(del, new Runnable() { public void run() {
            dlg.dismiss();
            withClient(a, idx, new Work() {
                public void run(Client c) throws Exception {
                    if (dir) deleteTree(c, child); else c.delete(child);
                    toast(a, "削除しました");
                }
            }, new Runnable() { public void run() { browse(a, idx, path); } });
        }});
    }
    private static void deleteTree(Client c, String path) throws Exception {
        try {
            String[][] list = c.list(path);
            for (int i = 0; i < list[0].length; i++) {
                String child = joinPath(path, list[0][i]);
                if ("1".equals(list[1][i])) deleteTree(c, child);
                else c.delete(child);
            }
        } catch (Exception ignored) {}
        c.delete(path);
    }
    private static void renameDialog(final Activity a, final int idx,
                                     final String path, final String name) {
        final Pal p = new Pal(a);
        LinearLayout root = column(a, 20);
        final EditText e = field(a, p, root, "新しい名前", "", name, InputType.TYPE_CLASS_TEXT);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle("名前変更");
        b.setView(root);
        b.setPositiveButton("変更", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) {
                final String nn = text(e);
                if (nn.length() == 0 || nn.contains("/")) {
                    toast(a, "名前を入れてください"); return;
                }
                withClient(a, idx, new Work() {
                    public void run(Client c) throws Exception {
                        c.rename(joinPath(path, name), joinPath(path, nn));
                        toast(a, "変更しました");
                    }
                }, new Runnable() { public void run() { browse(a, idx, path); } });
            }
        });
        b.setNegativeButton("キャンセル", null);
        showStyled(b, a, p);
    }
    private static void createMenu(final Activity a, final int idx, final String path) {
        final Pal p = new Pal(a);
        LinearLayout root = column(a, 8);
        LinearLayout folder = row(a, p, "フォルダを作成", null);
        LinearLayout file = row(a, p, "ファイルを作成", null);
        root.addView(folder); root.addView(divider(a, p)); root.addView(file);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle("新規作成");
        b.setView(root);
        b.setNegativeButton("閉じる", null);
        final AlertDialog dlg = showStyled(b, a, p);
        guardClick(folder, new Runnable() { public void run() {
            dismissThen(dlg, new Runnable() { public void run() { createDialog(a, idx, path, true); } });
        }});
        guardClick(file, new Runnable() { public void run() {
            dismissThen(dlg, new Runnable() { public void run() { createDialog(a, idx, path, false); } });
        }});
    }
    private static void createDialog(final Activity a, final int idx,
                                     final String path, final boolean dir) {
        final Pal p = new Pal(a);
        LinearLayout root = column(a, 20);
        final EditText e = field(a, p, root, dir ? "フォルダ名" : "ファイル名", "", "",
                InputType.TYPE_CLASS_TEXT);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle(dir ? "フォルダを作成" : "ファイルを作成");
        b.setView(root);
        b.setPositiveButton("作成", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int w) {
                final String nn = text(e);
                if (nn.length() == 0 || nn.contains("/")) {
                    toast(a, "名前を入れてください"); return;
                }
                withClient(a, idx, new Work() {
                    public void run(Client c) throws Exception {
                        if (dir) c.mkdir(joinPath(path, nn));
                        else c.writeBytes(joinPath(path, nn), new byte[0]);
                        toast(a, "作成しました");
                    }
                }, new Runnable() { public void run() { browse(a, idx, path); } });
            }
        });
        b.setNegativeButton("キャンセル", null);
        showStyled(b, a, p);
    }
    private static File downloadDir() {
        File d = new File(Environment.getExternalStoragePublicDirectory(
                Environment.DIRECTORY_DOWNLOADS), "MelodyFiles/FTP-SFTP");
        d.mkdirs();
        return d;
    }
    private static void download(final Activity a, final int idx, final String remote,
                                 final String name, final boolean open) {
        toast(a, "ダウンロード中…");
        withClient(a, idx, new Work() {
            public void run(Client c) throws Exception {
                File out = new File(downloadDir(), name);
                OutputStream os = new FileOutputStream(out);
                try {
                    InputStream in = c.openRead(remote);
                    try {
                        byte[] buf = new byte[65536];
                        int n;
                        while ((n = in.read(buf)) >= 0) if (n > 0) os.write(buf, 0, n);
                    } finally { in.close(); }
                } finally { os.close(); }
                c.finishRead();
                toast(a, "保存しました: " + out.getAbsolutePath());
                if (open) {
                    final File f = out;
                    UI.post(new Runnable() { public void run() { openLocal(a, f); } });
                }
            }
        }, null);
    }
    private static void openLocal(Activity a, File f) {
        try {
            String ext = "";
            int i = f.getName().lastIndexOf('.');
            if (i >= 0) ext = f.getName().substring(i + 1).toLowerCase();
            String mime = MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext);
            if (mime == null) mime = "*/*";
            Uri uri = Uri.parse("content://jp.melodyfiles.app.fileprovider"
                    + Uri.encode(f.getAbsolutePath(), "/"));
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(uri, mime);
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            a.startActivity(intent);
        } catch (Exception e) {
            toast(a, "開けませんでした: " + errText(e));
        }
    }
    private static void pickLocal(final Activity a, final int idx, final String path,
                                  final File dir) {
        final Pal p = new Pal(a);
        LinearLayout root = column(a, 8);
        File[] files = dir.listFiles();
        List<File> list = new ArrayList<>();
        if (files != null) for (File f : files) list.add(f);
        Collections.sort(list, new Comparator<File>() {
            public int compare(File x, File y) {
                if (x.isDirectory() != y.isDirectory()) return x.isDirectory() ? -1 : 1;
                return x.getName().compareToIgnoreCase(y.getName());
            }
        });
        if (list.isEmpty()) {
            TextView t = label(a, p, "ファイルがありません", 15f, p.sub);
            t.setPadding(dp(a, 12), dp(a, 12), dp(a, 12), dp(a, 12));
            root.addView(t);
        }
        for (final File f : list) {
            LinearLayout r = row(a, p, (f.isDirectory() ? "📁 " : "") + f.getName(),
                    f.isDirectory() ? "フォルダ" : sizeText(String.valueOf(f.length())));
            guardClick(r, new Runnable() { public void run() {
                if (f.isDirectory()) pickLocal(a, idx, path, f);
                else upload(a, idx, path, f);
            }});
            root.addView(r);
            root.addView(divider(a, p));
        }
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle("アップロードするファイル");
        b.setView(scroll(a, root));
        File parent = dir.getParentFile();
        if (parent != null) {
            final File par = parent;
            b.setNeutralButton("上へ", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) { pickLocal(a, idx, path, par); }
            });
        }
        b.setNegativeButton("閉じる", null);
        showStyled(b, a, p);
    }
    private static void upload(final Activity a, final int idx, final String path,
                               final File f) {
        toast(a, "アップロード中…");
        withClient(a, idx, new Work() {
            public void run(Client c) throws Exception {
                InputStream in = new FileInputStream(f);
                try {
                    OutputStream os = c.openWrite(joinPath(path, f.getName()));
                    try {
                        byte[] buf = new byte[65536];
                        int n;
                        while ((n = in.read(buf)) >= 0) if (n > 0) os.write(buf, 0, n);
                    } finally { os.close(); }
                } finally { in.close(); }
                c.finishWrite();
                toast(a, "アップロードしました");
            }
        }, new Runnable() { public void run() { browse(a, idx, path); } });
    }

    // ---------- client abstraction ----------
    private abstract static class Client {
        abstract void connect() throws Exception;
        abstract void close();
        abstract String[][] list(String path) throws Exception;
        abstract InputStream openRead(String path) throws Exception;
        abstract void finishRead() throws Exception;
        abstract OutputStream openWrite(String path) throws Exception;
        abstract void finishWrite() throws Exception;
        abstract void mkdir(String path) throws Exception;
        abstract void delete(String path) throws Exception;
        abstract void rename(String from, String to) throws Exception;
        void writeBytes(String path, byte[] data) throws Exception {
            OutputStream os = openWrite(path);
            try { os.write(data); } finally { os.close(); }
            finishWrite();
        }
    }

    private static String[][] toList(List<String> names, List<Boolean> dirs, List<Long> sizes) {
        int n = names.size();
        String[] nm = new String[n], dr = new String[n], sz = new String[n];
        for (int i = 0; i < n; i++) {
            nm[i] = names.get(i);
            dr[i] = dirs.get(i) ? "1" : "0";
            sz[i] = String.valueOf(sizes.get(i));
        }
        return new String[][]{nm, dr, sz};
    }

    // ---------- FTP (passive, binary) ----------
    private static final class FtpClient extends Client {
        private final String host, user, pass, auth;
        private final int port;
        private Socket ctrl;
        private BufferedReader in;
        private OutputStream out;
        private Socket data;

        FtpClient(String host, int port, String user, String pass, String auth) {
            this.host = host; this.port = port;
            this.user = user == null ? "" : user;
            this.pass = pass == null ? "" : pass;
            this.auth = auth == null ? "pass" : auth;
        }

        void connect() throws Exception {
            ctrl = new Socket();
            ctrl.connect(new InetSocketAddress(host, port), 15000);
            ctrl.setSoTimeout(30000);
            in = new BufferedReader(new InputStreamReader(ctrl.getInputStream(), StandardCharsets.UTF_8));
            out = ctrl.getOutputStream();
            expect(220, "接続");
            String u = "anon".equals(auth) ? "anonymous" : (user.length() == 0 ? "anonymous" : user);
            String p = "anon".equals(auth) ? "anonymous@" : pass;
            int code = cmd("USER " + u);
            if (code == 331) code = cmd("PASS " + p);
            if (code != 230) throw new Exception("FTP認証に失敗しました（" + code + "）");
            cmd("OPTS UTF8 ON");
            if (cmd("TYPE I") != 200) throw new Exception("FTPのバイナリ転送へ切り替えられませんでした");
        }

        void close() {
            try { if (data != null) data.close(); } catch (Exception ignored) {}
            try { if (ctrl != null) { cmd("QUIT"); ctrl.close(); } } catch (Exception ignored) {}
        }

        private String readLine() throws Exception {
            String line = in.readLine();
            if (line == null) throw new Exception("FTP接続が切れました");
            return line;
        }

        private int readReply() throws Exception {
            String line = readLine();
            if (line.length() < 3) throw new Exception("FTPの応答が正しくありません: " + line);
            int code;
            try { code = Integer.parseInt(line.substring(0, 3)); }
            catch (Exception e) { throw new Exception("FTPの応答が正しくありません: " + line); }
            if (line.length() > 3 && line.charAt(3) == '-') {
                String end = line.substring(0, 3) + " ";
                while (true) {
                    String l = readLine();
                    if (l.startsWith(end)) break;
                }
            }
            lastReply = line;
            return code;
        }
        private String lastReply = "";

        private int cmd(String c) throws Exception {
            out.write((c + "\r\n").getBytes(StandardCharsets.UTF_8));
            out.flush();
            return readReply();
        }

        private void expect(int want, String what) throws Exception {
            int code = readReply();
            if (code != want) throw new Exception("FTPの" + what + "に失敗しました（" + code + "）" + lastReply);
        }

        private Socket openData() throws Exception {
            int code = cmd("PASV");
            if (code != 227) throw new Exception("FTPのパッシブモードへ切り替えられませんでした（" + code + "）");
            Matcher m = Pattern.compile("\\((\\d+),(\\d+),(\\d+),(\\d+),(\\d+),(\\d+)\\)").matcher(lastReply);
            if (!m.find()) throw new Exception("FTPのパッシブ応答が正しくありません");
            String ip = m.group(1) + "." + m.group(2) + "." + m.group(3) + "." + m.group(4);
            int p = Integer.parseInt(m.group(5)) * 256 + Integer.parseInt(m.group(6));
            data = new Socket();
            data.connect(new InetSocketAddress(ip, p), 15000);
            data.setSoTimeout(60000);
            return data;
        }

        private void finishData(String what) throws Exception {
            try { if (data != null) data.close(); } catch (Exception ignored) {}
            data = null;
            int code = readReply();
            if (code != 226 && code != 250) {
                throw new Exception("FTPの" + what + "に失敗しました（" + code + "）" + lastReply);
            }
        }

        String[][] list(String path) throws Exception {
            List<String> names = new ArrayList<>();
            List<Boolean> dirs = new ArrayList<>();
            List<Long> sizes = new ArrayList<>();
            Socket d = openData();
            int code = cmd("MLSD " + path);
            if (code == 150 || code == 125) {
                BufferedReader r = new BufferedReader(
                        new InputStreamReader(d.getInputStream(), StandardCharsets.UTF_8));
                String line;
                while ((line = r.readLine()) != null) {
                    int sp = line.indexOf(' ');
                    if (sp < 0) continue;
                    String facts = line.substring(0, sp).toLowerCase();
                    String name = line.substring(sp + 1);
                    if (name.equals(".") || name.equals("..")) continue;
                    if (facts.contains("type=cdir") || facts.contains("type=pdir")) continue;
                    boolean dir = facts.contains("type=dir");
                    long size = 0;
                    Matcher sm = Pattern.compile("size=(\\d+)").matcher(facts);
                    if (sm.find()) size = Long.parseLong(sm.group(1));
                    names.add(name); dirs.add(dir); sizes.add(size);
                }
                finishData("一覧の取得");
                return toList(names, dirs, sizes);
            }
            try { d.close(); } catch (Exception ignored) {}
            data = null;
            d = openData();
            code = cmd("LIST " + path);
            if (code != 150 && code != 125) {
                throw new Exception("FTPの一覧取得に失敗しました（" + code + "）" + lastReply);
            }
            BufferedReader r = new BufferedReader(
                    new InputStreamReader(d.getInputStream(), StandardCharsets.UTF_8));
            String line;
            while ((line = r.readLine()) != null) {
                parseListLine(line, names, dirs, sizes);
            }
            finishData("一覧の取得");
            return toList(names, dirs, sizes);
        }

        private void parseListLine(String line, List<String> names, List<Boolean> dirs,
                                   List<Long> sizes) {
            if (line.length() == 0 || line.startsWith("total")) return;
            // Unix: drwxr-xr-x 2 user group 4096 Jan  1  2020 name
            Matcher um = Pattern.compile(
                    "^([d\\-l])\\S{9}\\s+\\d+\\s+\\S+\\s+\\S+\\s+(\\d+)\\s+\\S+\\s+\\d+\\s+\\S+\\s+(.+)$")
                    .matcher(line);
            if (um.matches()) {
                String name = um.group(3);
                int arrow = name.indexOf(" -> ");
                if (arrow >= 0) name = name.substring(0, arrow);
                if (name.equals(".") || name.equals("..")) return;
                names.add(name);
                dirs.add("d".equals(um.group(1)));
                sizes.add(Long.parseLong(um.group(2)));
                return;
            }
            // Windows: 01-01-20  01:00PM <DIR> name / 01-01-20 01:00PM 123 name
            Matcher wm = Pattern.compile(
                    "^\\d{2}-\\d{2}-\\d{2}\\s+\\d{2}:\\d{2}[AP]M\\s+(<DIR>|\\d+)\\s+(.+)$")
                    .matcher(line);
            if (wm.matches()) {
                String name = wm.group(2);
                if (name.equals(".") || name.equals("..")) return;
                boolean dir = "<DIR>".equals(wm.group(1));
                names.add(name); dirs.add(dir);
                sizes.add(dir ? 0L : Long.parseLong(wm.group(1)));
            }
        }

        InputStream openRead(String path) throws Exception {
            Socket d = openData();
            int code = cmd("RETR " + path);
            if (code != 150 && code != 125) {
                throw new Exception("FTPの読み取りに失敗しました（" + code + "）" + lastReply);
            }
            return d.getInputStream();
        }
        void finishRead() throws Exception { finishData("読み取り"); }

        OutputStream openWrite(String path) throws Exception {
            Socket d = openData();
            int code = cmd("STOR " + path);
            if (code != 150 && code != 125) {
                throw new Exception("FTPの書き込みに失敗しました（" + code + "）" + lastReply);
            }
            return d.getOutputStream();
        }
        void finishWrite() throws Exception { finishData("書き込み"); }

        void mkdir(String path) throws Exception {
            int code = cmd("MKD " + path);
            if (code != 257 && code != 250) {
                throw new Exception("FTPのフォルダ作成に失敗しました（" + code + "）" + lastReply);
            }
        }

        void delete(String path) throws Exception {
            int code = cmd("DELE " + path);
            if (code == 250) return;
            code = cmd("RMD " + path);
            if (code != 250) {
                throw new Exception("FTPの削除に失敗しました（" + code + "）" + lastReply);
            }
        }

        void rename(String from, String to) throws Exception {
            int code = cmd("RNFR " + from);
            if (code != 350) throw new Exception("FTPの名前変更に失敗しました（" + code + "）" + lastReply);
            code = cmd("RNTO " + to);
            if (code != 250) throw new Exception("FTPの名前変更に失敗しました（" + code + "）" + lastReply);
        }
    }

    // ---------- SFTP via bundled JSch (reflection, same dex) ----------
    private static ClassLoader jsch() {
        return FtpSftpPlugin.class.getClassLoader();
    }

    private static final class SftpClient extends Client {
        private final String host, user, pass, auth, key, phrase;
        private final int port;
        private Object session, channel;

        SftpClient(String host, int port, String user, String pass,
                   String auth, String key, String phrase) {
            this.host = host; this.port = port;
            this.user = user == null ? "" : user;
            this.pass = pass == null ? "" : pass;
            this.auth = auth == null ? "pass" : auth;
            this.key = key == null ? "" : key;
            this.phrase = phrase == null ? "" : phrase;
        }

        private Object invoke(Object o, String name, Class<?>[] types, Object... args)
                throws Exception {
            Method m = o.getClass().getMethod(name, types);
            try { return m.invoke(o, args); }
            catch (java.lang.reflect.InvocationTargetException e) {
                Throwable t = e.getCause();
                if (t instanceof Exception) throw (Exception) t;
                throw e;
            }
        }

        void connect() throws Exception {
            ClassLoader cl = jsch();
            Class<?> jschCls = Class.forName("com.jcraft.jsch.JSch", true, cl);
            Object jsch = jschCls.newInstance();
            if ("key".equals(auth)) {
                if (key.length() == 0) throw new Exception("秘密鍵ファイルの場所が入っていません");
                if (phrase.length() > 0) {
                    invoke(jsch, "addIdentity",
                            new Class<?>[]{String.class, String.class}, key, phrase);
                } else {
                    invoke(jsch, "addIdentity", new Class<?>[]{String.class}, key);
                }
            }
            session = invoke(jsch, "getSession",
                    new Class<?>[]{String.class, String.class, int.class}, user, host, port);
            if (!"key".equals(auth)) {
                invoke(session, "setPassword", new Class<?>[]{String.class}, pass);
            }
            invoke(session, "setConfig",
                    new Class<?>[]{String.class, String.class},
                    "StrictHostKeyChecking", "no");
            invoke(session, "setTimeout", new Class<?>[]{int.class}, 30000);
            try {
                invoke(session, "connect", new Class<?>[]{int.class}, 15000);
            } catch (Exception e) {
                throw new Exception("SFTP接続に失敗しました: " + e.getMessage());
            }
            channel = invoke(session, "openChannel", new Class<?>[]{String.class}, "sftp");
            invoke(channel, "connect", new Class<?>[]{int.class}, 15000);
        }

        void close() {
            try { if (channel != null) invoke(channel, "disconnect", new Class<?>[0]); }
            catch (Exception ignored) {}
            try { if (session != null) invoke(session, "disconnect", new Class<?>[0]); }
            catch (Exception ignored) {}
        }

        String[][] list(String path) throws Exception {
            Object v = invoke(channel, "ls", new Class<?>[]{String.class}, path);
            List<String> names = new ArrayList<>();
            List<Boolean> dirs = new ArrayList<>();
            List<Long> sizes = new ArrayList<>();
            for (Object e : (Vector<?>) v) {
                String name = (String) invoke(e, "getFilename", new Class<?>[0]);
                if (name.equals(".") || name.equals("..")) continue;
                Object attrs = invoke(e, "getAttrs", new Class<?>[0]);
                Boolean dir = (Boolean) invoke(attrs, "isDir", new Class<?>[0]);
                Long size = (Long) invoke(attrs, "getSize", new Class<?>[0]);
                names.add(name); dirs.add(dir); sizes.add(size);
            }
            return toList(names, dirs, sizes);
        }

        InputStream openRead(String path) throws Exception {
            return (InputStream) invoke(channel, "get", new Class<?>[]{String.class}, path);
        }
        void finishRead() {}
        OutputStream openWrite(String path) throws Exception {
            return (OutputStream) invoke(channel, "put", new Class<?>[]{String.class}, path);
        }
        void finishWrite() {}
        void mkdir(String path) throws Exception {
            invoke(channel, "mkdir", new Class<?>[]{String.class}, path);
        }
        void delete(String path) throws Exception {
            try {
                invoke(channel, "rm", new Class<?>[]{String.class}, path);
            } catch (Exception e) {
                invoke(channel, "rmdir", new Class<?>[]{String.class}, path);
            }
        }
        void rename(String from, String to) throws Exception {
            invoke(channel, "rename",
                    new Class<?>[]{String.class, String.class}, from, to);
        }
    }

}
