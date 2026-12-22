package jp.melodyfiles.app;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/**
 * Imports a local plugin package selected through "ファイルから追加".
 *
 * A package is a jar/zip whose root contains classes.dex and plugin.json.
 * The jar is stored as pluginDir/<id>.jar and the module definition is kept
 * in the existing ext_repo_defs preference with plugin="local".
 */
public final class PluginPackageImporter {

    private PluginPackageImporter() {
    }

    public static String importPackage(Context context, byte[] bytes, File pluginDir,
                                       Map pluginClasses) {
        try {
            if (context == null || bytes == null || pluginDir == null) return formatError();

            byte[] pluginJson = null;
            boolean hasDex = false;
            ZipInputStream zip = new ZipInputStream(new ByteArrayInputStream(bytes));
            try {
                ZipEntry entry;
                while ((entry = zip.getNextEntry()) != null) {
                    String name = entry.getName();
                    if ("plugin.json".equals(name)) {
                        pluginJson = readLimited(zip, 64 * 1024);
                    } else if ("classes.dex".equals(name)) {
                        byte[] header = new byte[4];
                        int read = readFully(zip, header);
                        hasDex = read == 4
                                && header[0] == 'd' && header[1] == 'e'
                                && header[2] == 'x' && header[3] == '\n';
                    }
                    zip.closeEntry();
                }
            } finally {
                zip.close();
            }
            if (pluginJson == null || !hasDex) return formatError();

            JSONObject meta = new JSONObject(new String(pluginJson, "UTF-8"));
            String id = meta.optString("id", "").trim();
            String name = meta.optString("name", "").trim();
            String desc = meta.optString("desc", "");
            String entryClass = meta.optString("entry", "").trim();
            String version = meta.optString("version", "");
            if (!validId(id) || name.length() == 0 || entryClass.length() == 0) {
                return formatError();
            }

            if (!pluginDir.isDirectory() && !pluginDir.mkdirs() && !pluginDir.isDirectory()) {
                return formatError();
            }
            File target = new File(pluginDir, id + ".jar");
            File temp = new File(pluginDir, id + ".jar.tmp");
            if (temp.exists() && !temp.delete()) return formatError();
            FileOutputStream out = new FileOutputStream(temp);
            try {
                out.write(bytes);
                out.flush();
                try {
                    out.getFD().sync();
                } catch (Exception ignored) {
                }
            } finally {
                out.close();
            }
            if (target.exists() && !target.delete()) {
                temp.delete();
                return formatError();
            }
            if (!temp.renameTo(target)) {
                temp.delete();
                return formatError();
            }
            target.setReadOnly();

            SharedPreferences prefs = context.getSharedPreferences(
                    "melody", Context.MODE_PRIVATE);
            String existing = prefs.getString("ext_repo_defs", "");
            JSONArray oldDefs = existing == null || existing.length() == 0
                    ? new JSONArray() : new JSONArray(existing);
            JSONArray newDefs = new JSONArray();
            boolean replaced = false;
            for (int i = 0; i < oldDefs.length(); i++) {
                JSONObject def = oldDefs.optJSONObject(i);
                if (def == null) continue;
                if (id.equals(def.optString("id", ""))) {
                    replaced = true;
                    continue;
                }
                newDefs.put(def);
            }
            JSONObject def = new JSONObject();
            def.put("id", id);
            def.put("name", name);
            def.put("desc", desc);
            def.put("plugin", "local");
            def.put("entry", entryClass);
            def.put("version", version);
            newDefs.put(def);
            prefs.edit().putString("ext_repo_defs", newDefs.toString()).apply();

            if (pluginClasses != null) pluginClasses.remove(id);
            return replaced
                    ? "モジュールを更新しました: " + name
                    : "モジュールを追加しました: 1件";
        } catch (Throwable t) {
            return formatError();
        }
    }

    private static boolean validId(String id) {
        if (id == null || id.length() == 0 || id.length() > 64) return false;
        if ("thumb".equals(id) || "size".equals(id) || "info".equals(id)
                || "sample".equals(id) || "trash".equals(id)) {
            return false;
        }
        if (id.contains("..")) return false;
        for (int i = 0; i < id.length(); i++) {
            char c = id.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9') || c == '.' || c == '_' || c == '-';
            if (!ok) return false;
            if (i == 0 && (c == '.' || c == '_' || c == '-')) return false;
        }
        return true;
    }

    private static byte[] readLimited(InputStream in, int limit) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        int total = 0;
        int read;
        while ((read = in.read(buffer)) > 0) {
            total += read;
            if (total > limit) throw new IllegalArgumentException("plugin.json too large");
            out.write(buffer, 0, read);
        }
        return out.toByteArray();
    }

    private static int readFully(InputStream in, byte[] buffer) throws Exception {
        int total = 0;
        while (total < buffer.length) {
            int read = in.read(buffer, total, buffer.length - total);
            if (read < 0) break;
            total += read;
        }
        return total;
    }

    private static String formatError() {
        return "ファイルの形式が正しくありません";
    }
}
