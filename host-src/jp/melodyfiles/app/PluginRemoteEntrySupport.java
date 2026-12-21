package jp.melodyfiles.app;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Entry row on the remote connection screen for the FTP/SFTP plugin jar.
 * The plugin itself lives in the separate jar; this only shows the entry
 * when that extension is added and ON, and forwards the tap to its onOpen.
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

    public static void addEntry(final Activity a, LinearLayout list) {
        try {
            Object modules = call(a, "buildExtModules", new Class<?>[0]);
            if (!(modules instanceof List)) return;
            String[] found = null;
            for (Object item : (List<?>) modules) {
                if (!(item instanceof String[])) continue;
                String[] m = (String[]) item;
                if (m.length >= 4 && "ftpsftp".equals(m[0]) && "plugin".equals(m[3])) {
                    found = m;
                    break;
                }
            }
            if (found == null) return;
            Object on = call(a, "extOn", new Class<?>[]{String.class}, "ftpsftp");
            if (!Boolean.TRUE.equals(on)) return;
            final String[] module = found;

            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(dp(a, 16), dp(a, 10), dp(a, 16), dp(a, 10));
            row.setClickable(true);
            call(a, "materialRipple", new Class<?>[]{View.class, int.class}, row, 0);
            Object dark = getField(a, "darkMode");
            boolean isDark = dark instanceof Boolean && (Boolean) dark;
            TextView title = new TextView(a);
            title.setText("FTP/SFTP");
            title.setTextSize(17f);
            title.setTextColor(isDark ? 0xFFDEDEDF : 0xFF1F1F20);
            title.setSingleLine(true);
            row.addView(title);
            TextView sub = new TextView(a);
            sub.setText("拡張機能の接続先を開く");
            sub.setTextSize(13f);
            sub.setTextColor(isDark ? 0xFFB3B3B4 : 0xFF8A8A8B);
            sub.setSingleLine(true);
            row.addView(sub);

            final int slop = ViewConfiguration.get(a).getScaledTouchSlop();
            final float[] down = new float[2];
            final boolean[] moved = new boolean[1];
            row.setOnTouchListener(new View.OnTouchListener() {
                public boolean onTouch(View v, MotionEvent e) {
                    switch (e.getActionMasked()) {
                        case MotionEvent.ACTION_DOWN:
                            down[0] = e.getX(); down[1] = e.getY(); moved[0] = false;
                            break;
                        case MotionEvent.ACTION_MOVE:
                            if (Math.abs(e.getX() - down[0]) > slop
                                    || Math.abs(e.getY() - down[1]) > slop) {
                                moved[0] = true;
                                v.setPressed(false);
                            }
                            break;
                        case MotionEvent.ACTION_UP:
                            v.setPressed(false);
                            if (!moved[0]) open(a, module);
                            return true;
                        case MotionEvent.ACTION_CANCEL:
                            v.setPressed(false);
                            return true;
                    }
                    return false;
                }
            });
            list.addView(row);
            View divider = new View(a);
            divider.setBackgroundColor(isDark ? 0xFF424243 : 0xFFDDDDDD);
            divider.setLayoutParams(new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, Math.max(1, dp(a, 1) / 2)));
            list.addView(divider);
        } catch (Throwable ignored) {}
    }

    private static void open(Activity a, String[] module) {
        try {
            Object cls = call(a, "loadPluginClass",
                    new Class<?>[]{String[].class}, (Object) module);
            if (!(cls instanceof Class)) throw new Exception("load");
            Method m = ((Class<?>) cls).getMethod("onOpen", Activity.class);
            m.invoke(null, a);
        } catch (Throwable e) {
            String msg = "FTP/SFTPプラグインを開けませんでした。設定→拡張機能→「ファイルから追加」で FtpSftpプラグインのjarを追加し直してください";
            Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
        }
    }
}
