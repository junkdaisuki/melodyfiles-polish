package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.text.InputType;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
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
import java.util.List;
import java.util.Vector;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import dalvik.system.DexClassLoader;

/**
 * FTP / SFTP support for the remote folder surface.
 * Connections live in the same "remote_smb" preferences as SMB connections,
 * with extra keys: proto (smb/ftp/sftp), port, auth (pass/key/anon),
 * key (private key file path, SFTP), phrase (key passphrase).
 * Passwords and passphrases stay on the device only.
 * SFTP uses the JSch library bundled as assets/ftpsftp.jar (classes.dex),
 * loaded at runtime; FTP is implemented directly (passive mode, binary).
 */
public final class FtpSftpSupport {
    private FtpSftpSupport() {}

    // ---------- reflection helpers for MainActivity private members ----------
    private static Object getField(Object o, String name) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        } catch (Exception e) { return null; }
    }
    private static int getInt(Object o, String name) {
        Object v = getField(o, name);
        return v instanceof Integer ? (Integer) v : 0;
    }
    private static long getLong(Object o, String name) {
        Object v = getField(o, name);
        return v instanceof Long ? (Long) v : 0L;
    }
    private static boolean getBool(Object o, String name) {
        Object v = getField(o, name);
        return v instanceof Boolean && (Boolean) v;
    }
    private static void setField(Object o, String name, Object v) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.set(o, v);
        } catch (Exception ignored) {}
    }
    private static Object call(Object o, String name, Class<?>[] types, Object... args) {
        try {
            Method m = o.getClass().getDeclaredMethod(name, types);
            m.setAccessible(true);
            return m.invoke(o, args);
        } catch (Exception e) { return null; }
    }

    private static boolean extOn(Activity a) {
        Object prefs = getField(a, "prefs");
        if (prefs instanceof SharedPreferences) {
            return ((SharedPreferences) prefs).getBoolean("ext_ftpsftp", true);
        }
        return true;
    }

    private static JSONArray loadConns(Activity a) {
        try {
            String s = a.getSharedPreferences("remote_smb", Context.MODE_PRIVATE)
                    .getString("connections", "[]");
            return new JSONArray(s == null || s.length() == 0 ? "[]" : s);
        } catch (Exception e) { return new JSONArray(); }
    }

    private static JSONObject findConn(Activity a, String host, String share, String user) {
        JSONArray arr = loadConns(a);
        int idx = getInt(a, "remoteBrowseIndex");
        if (idx >= 0 && idx < arr.length()) {
            JSONObject o = arr.optJSONObject(idx);
            if (o != null && host.equals(o.optString("host", ""))) return o;
        }
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            if (host.equals(o.optString("host", ""))
                    && share.equals(o.optString("share", ""))
                    && user.equals(o.optString("user", ""))) return o;
        }
        return null;
    }

    // ---------- entry point hooked at the start of smbList ----------
    /** Returns null for SMB connections so the original path runs. */
    public static String[][] handle(Activity a, String host, String share, String user,
                                    String pass, String path) throws Exception {
        JSONObject conn = findConn(a, host, share, user);
        String proto = conn == null ? "smb" : conn.optString("proto", "smb");
        if (!"ftp".equals(proto) && !"sftp".equals(proto)) return null;
        if (!extOn(a)) {
            throw new Exception("拡張機能でFTP/SFTPをONにしてください");
        }
        int port = conn.optInt("port", "ftp".equals(proto) ? 21 : 22);
        if (port <= 0) port = "ftp".equals(proto) ? 21 : 22;
        String auth = conn.optString("auth", "pass");
        String key = conn.optString("key", "");
        String phrase = conn.optString("phrase", "");
        String start = share == null ? "" : share.trim();
        Client c = "ftp".equals(proto)
                ? new FtpClient(host, port, user, pass, auth)
                : new SftpClient(a, host, port, user, pass, auth, key, phrase);
        try {
            c.connect();
            Object dlOut = getField(a, "remoteDlOut");
            int kind = getInt(a, "remoteOpKind");
            if (dlOut instanceof File) {
                String dlPath = (String) getField(a, "remoteDlPath");
                downloadTo(a, c, full(start, dlPath), (File) dlOut);
                return emptyList();
            }
            if (kind != 0) {
                runOp(a, c, start, kind);
                return emptyList();
            }
            return c.list(full(start, path));
        } finally {
            c.close();
        }
    }

    private static String[][] emptyList() {
        return new String[][]{new String[0], new String[0], new String[0]};
    }

    /** Remote paths inside the app use backslash separators, relative to the start folder. */
    private static String full(String start, String rel) {
        String s = start == null ? "" : start.replace('\\', '/');
        while (s.endsWith("/")) s = s.substring(0, s.length() - 1);
        String r = rel == null ? "" : rel.replace('\\', '/');
        while (r.startsWith("/")) r = r.substring(1);
        if (s.length() == 0) return "/" + r;
        if (!s.startsWith("/")) s = "/" + s;
        return r.length() == 0 ? s : s + "/" + r;
    }

    private static void checkAbort(Activity a) throws Exception {
        if (getBool(a, "remotePasteAbort") || getBool(a, "remoteDlAbort")) {
            throw new Exception("やめました");
        }
    }

    private static void downloadTo(Activity a, Client c, String remote, File out) throws Exception {
        long size = getLong(a, "remoteDlSize");
        OutputStream os = new FileOutputStream(out);
        try {
            InputStream in = c.openRead(remote);
            try {
                byte[] buf = new byte[65536];
                long done = 0;
                int n;
                while ((n = in.read(buf)) >= 0) {
                    if (n == 0) continue;
                    checkAbort(a);
                    os.write(buf, 0, n);
                    done += n;
                    setField(a, "remoteDlDone", done);
                    if (size > 0) setField(a, "remoteDlPct", (int) Math.min(100, done * 100 / size));
                }
            } finally { in.close(); }
        } finally { os.close(); }
        c.finishRead();
    }

    private static void runOp(Activity a, Client c, String start, int kind) throws Exception {
        String src = (String) getField(a, "remoteOpSrc");
        String dst = (String) getField(a, "remoteOpDst");
        if (kind == 1) { // rename
            String[] ss = lines(src), ds = lines(dst);
            for (int i = 0; i < ss.length && i < ds.length; i++) {
                if (ss[i].length() == 0) continue;
                c.rename(full(start, ss[i]), full(start, ds[i]));
            }
        } else if (kind == 2) { // delete (already expanded, deepest last in list order)
            for (String s : lines(src)) {
                if (s.length() == 0) continue;
                c.delete(full(start, s));
            }
        } else if (kind == 10) { // mkdir
            c.mkdir(full(start, src));
        } else if (kind == 11) { // create empty file
            c.writeBytes(full(start, src), new byte[0]);
        } else if (kind == 12) { // text editor write-back
            String p = (String) getField(a, "remoteTextPath");
            String content = (String) getField(a, "remoteTextUploading");
            c.writeBytes(full(start, p),
                    (content == null ? "" : content).getBytes(StandardCharsets.UTF_8));
        } else if (kind >= 3 && kind <= 9) {
            runEntries(a, c, start, kind);
        }
    }

    private static String[] lines(String s) {
        return s == null ? new String[0] : s.split("\n", -1);
    }

    private static void runEntries(Activity a, Client c, String start, int kind) throws Exception {
        String entries = (String) getField(a, "remotePasteEntries");
        if (entries == null || entries.length() == 0) return;
        List<String[]> list = new ArrayList<>();
        for (String line : entries.split("\n", -1)) {
            String[] p = line.split("\t", -1);
            if (p.length >= 4) list.add(p);
        }
        for (String[] p : list) {
            checkAbort(a);
            boolean dir = "D".equals(p[0]);
            long size = 0;
            try { size = Long.parseLong(p[1]); } catch (Exception ignored) {}
            String from = p[2], to = p[3];
            if (kind == 7) {
                c.delete(full(start, from));
            } else if (dir) {
                if (kind == 3) {
                    new File(to).mkdirs();
                } else {
                    c.mkdir(full(start, to));
                }
            } else if (kind == 3) { // remote -> local
                downloadEntry(a, c, full(start, from), new File(to), size);
            } else if (kind == 4) { // remote -> remote (same connection)
                copyRemote(a, c, full(start, from), full(start, to), size);
            } else if (kind == 5) { // local -> remote
                uploadEntry(a, c, new File(from), full(start, to), size);
            }
            setField(a, "remotePasteItemsDone", getInt(a, "remotePasteItemsDone") + 1);
            call(a, "postPasteProgress", new Class<?>[0]);
        }
        if (kind == 3 && getBool(a, "remotePasteCut")) {
            for (int i = list.size() - 1; i >= 0; i--) {
                checkAbort(a);
                c.delete(full(start, list.get(i)[2]));
            }
        }
    }

    private static void addDone(Activity a, long n) {
        setField(a, "remotePasteDone", getLong(a, "remotePasteDone") + n);
        call(a, "postPasteProgress", new Class<?>[0]);
    }

    private static void downloadEntry(Activity a, Client c, String remote, File out, long size)
            throws Exception {
        File parent = out.getParentFile();
        if (parent != null) parent.mkdirs();
        OutputStream os = new FileOutputStream(out);
        try {
            InputStream in = c.openRead(remote);
            try {
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) >= 0) {
                    if (n == 0) continue;
                    checkAbort(a);
                    os.write(buf, 0, n);
                    addDone(a, n);
                }
            } finally { in.close(); }
        } finally { os.close(); }
        c.finishRead();
    }

    private static void uploadEntry(Activity a, Client c, File in, String remote, long size)
            throws Exception {
        InputStream is = new FileInputStream(in);
        try {
            OutputStream os = c.openWrite(remote);
            try {
                byte[] buf = new byte[65536];
                int n;
                while ((n = is.read(buf)) >= 0) {
                    if (n == 0) continue;
                    checkAbort(a);
                    os.write(buf, 0, n);
                    addDone(a, n);
                }
            } finally { os.close(); }
        } finally { is.close(); }
        c.finishWrite();
    }

    private static void copyRemote(Activity a, Client c, String from, String to, long size)
            throws Exception {
        // Read fully first: FTP/SFTP single channel cannot read and write at once safely.
        InputStream in = c.openRead(from);
        java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
        try {
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) >= 0) {
                if (n == 0) continue;
                checkAbort(a);
                bos.write(buf, 0, n);
            }
        } finally { in.close(); }
        c.finishRead();
        byte[] data = bos.toByteArray();
        OutputStream os = c.openWrite(to);
        try { os.write(data); } finally { os.close(); }
        c.finishWrite();
        addDone(a, data.length);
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

    // ---------- SFTP via bundled JSch (reflection) ----------
    private static ClassLoader jschLoader;
    private static synchronized ClassLoader jsch(Activity a) throws Exception {
        if (jschLoader != null) return jschLoader;
        File jar = new File(a.getFilesDir(), "ftpsftp.jar");
        InputStream in = a.getAssets().open("ftpsftp.jar");
        OutputStream os = new FileOutputStream(jar);
        try {
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) >= 0) if (n > 0) os.write(buf, 0, n);
        } finally { in.close(); os.close(); }
        File opt = new File(a.getFilesDir(), "ftpsftp-opt");
        opt.mkdirs();
        jschLoader = new DexClassLoader(jar.getAbsolutePath(), opt.getAbsolutePath(),
                null, FtpSftpSupport.class.getClassLoader());
        return jschLoader;
    }

    private static final class SftpClient extends Client {
        private final Activity act;
        private final String host, user, pass, auth, key, phrase;
        private final int port;
        private Object session, channel;

        SftpClient(Activity a, String host, int port, String user, String pass,
                   String auth, String key, String phrase) {
            this.act = a; this.host = host; this.port = port;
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
            ClassLoader cl = jsch(act);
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

    // ---------- connection edit dialog ----------
    /** Returns true when handled here; false to fall back to the original SMB dialog. */
    public static boolean showEdit(final Activity a, final int index, String[] preset) {
        JSONArray arr = loadConns(a);
        JSONObject cur = (index >= 0 && index < arr.length()) ? arr.optJSONObject(index) : null;
        String curProto = cur == null ? "smb" : cur.optString("proto", "smb");
        if (!extOn(a)) {
            if ("ftp".equals(curProto) || "sftp".equals(curProto)) {
                Toast.makeText(a, "拡張機能でFTP/SFTPをONにしてください", Toast.LENGTH_LONG).show();
                return true;
            }
            return false;
        }
        final JSONObject existing = cur;
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(a, 20);
        Object mat = getField(a, "materialMode");
        if (mat instanceof Boolean && (Boolean) mat) {
            root.setPadding(0, 0, 0, 0);
        } else {
            root.setPadding(pad, dp(a, 4), pad, dp(a, 8));
        }

        final EditText name = field(a, root, "名前", "例: 自宅PC",
                preset != null && preset.length > 0 ? preset[0]
                        : cur == null ? "" : cur.optString("name", ""), InputType.TYPE_CLASS_TEXT);
        final RadioGroup protoGroup = radioGroup(a, root, "種類",
                new String[]{"SMB", "FTP", "SFTP"},
                "ftp".equals(curProto) ? 1 : "sftp".equals(curProto) ? 2 : 0);
        final EditText host = field(a, root, "ホスト", "例: 192.168.1.10",
                preset != null && preset.length > 1 ? preset[1]
                        : cur == null ? "" : cur.optString("host", ""), InputType.TYPE_CLASS_TEXT);
        final LinearLayout portBox = box(a, root);
        final EditText port = field(a, portBox, "ポート", "FTPは21、SFTPは22",
                cur == null || cur.optInt("port", 0) == 0 ? ""
                        : String.valueOf(cur.optInt("port", 0)), InputType.TYPE_CLASS_NUMBER);
        final EditText share = field(a, root, "共有名 / 開始フォルダ", "例: 共有フォルダ",
                preset != null && preset.length > 2 ? preset[2]
                        : cur == null ? "" : cur.optString("share", ""), InputType.TYPE_CLASS_TEXT);
        final RadioGroup authGroup = radioGroup(a, root, "認証方法",
                new String[]{"パスワード認証", "鍵認証（SFTP）", "匿名（FTP）"},
                cur != null && "key".equals(cur.optString("auth", "pass")) ? 1
                        : cur != null && "anon".equals(cur.optString("auth", "pass")) ? 2 : 0);
        final LinearLayout userBox = box(a, root);
        final EditText user = field(a, userBox, "ユーザー名", "空欄でも可",
                preset != null && preset.length > 3 ? preset[3]
                        : cur == null ? "" : cur.optString("user", ""), InputType.TYPE_CLASS_TEXT);
        final LinearLayout passBox = box(a, root);
        final EditText pass = field(a, passBox, "パスワード",
                cur == null ? "アカウントのパスワード（PIN不可）" : "保存済みは空欄で維持（PIN不可）",
                "", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        final LinearLayout keyBox = box(a, root);
        final EditText key = field(a, keyBox, "秘密鍵ファイルの場所",
                "例: /storage/emulated/0/Download/id_ed25519",
                cur == null ? "" : cur.optString("key", ""), InputType.TYPE_CLASS_TEXT);
        final LinearLayout phraseBox = box(a, root);
        final EditText phrase = field(a, phraseBox, "パスフレーズ",
                cur == null ? "必要な場合だけ" : "保存済みは空欄で維持",
                "", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);

        final Runnable refresh = new Runnable() {
            public void run() {
                int p = checkedIndex(protoGroup);
                int au = checkedIndex(authGroup);
                // Disable auth choices that do not apply to the protocol.
                setRadioEnabled(authGroup, 1, p == 2);
                setRadioEnabled(authGroup, 2, p == 1);
                if (p == 0 && au != 0) checkRadio(authGroup, 0);
                if (p == 1 && au == 1) checkRadio(authGroup, 0);
                if (p == 2 && au == 2) checkRadio(authGroup, 0);
                au = checkedIndex(authGroup);
                portBox.setVisibility(p == 0 ? View.GONE : View.VISIBLE);
                userBox.setVisibility(au == 2 ? View.GONE : View.VISIBLE);
                passBox.setVisibility(au == 0 ? View.VISIBLE : View.GONE);
                keyBox.setVisibility(au == 1 ? View.VISIBLE : View.GONE);
                phraseBox.setVisibility(au == 1 ? View.VISIBLE : View.GONE);
                if (port.getText().toString().trim().length() == 0 && p != 0) {
                    port.setHint(p == 1 ? "21" : "22");
                }
            }
        };
        protoGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(RadioGroup g, int id) { refresh.run(); }
        });
        authGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(RadioGroup g, int id) { refresh.run(); }
        });
        refresh.run();

        ScrollView scroll = new ScrollView(a);
        scroll.addView(root);
        AlertDialog.Builder b = new AlertDialog.Builder(a);
        b.setTitle(index >= 0 ? "接続先を編集" : "接続先を追加");
        b.setView(scroll);
        b.setPositiveButton("保存", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface d, int which) {
                save(a, index, existing, name, protoGroup, host, port, share,
                        authGroup, user, pass, key, phrase);
            }
        });
        b.setNegativeButton("キャンセル", null);
        AlertDialog dialog = b.show();
        call(a, "remoteStyle", new Class<?>[]{AlertDialog.class}, dialog);
        return true;
    }

    private static void save(Activity a, int index, JSONObject existing, EditText name,
                             RadioGroup protoGroup, EditText host, EditText port,
                             EditText share, RadioGroup authGroup, EditText user,
                             EditText pass, EditText key, EditText phrase) {
        try {
            int p = checkedIndex(protoGroup);
            int au = checkedIndex(authGroup);
            String proto = p == 1 ? "ftp" : p == 2 ? "sftp" : "smb";
            String auth = au == 1 ? "key" : au == 2 ? "anon" : "pass";
            String nm = text(name), hs = text(host), sh = text(share);
            if (nm.length() == 0 || hs.length() == 0 || ("smb".equals(proto) && sh.length() == 0)) {
                Toast.makeText(a, "smb".equals(proto)
                        ? "名前、ホスト、共有名を入れてください"
                        : "名前とホストを入れてください", Toast.LENGTH_LONG).show();
                return;
            }
            if ("key".equals(auth) && text(key).length() == 0) {
                Toast.makeText(a, "秘密鍵ファイルの場所を入れてください", Toast.LENGTH_LONG).show();
                return;
            }
            int portNum = 0;
            String portText = text(port);
            if (portText.length() > 0) {
                try { portNum = Integer.parseInt(portText); } catch (Exception e) { portNum = 0; }
            }
            if (portNum <= 0) portNum = "ftp".equals(proto) ? 21 : "sftp".equals(proto) ? 22 : 0;

            JSONArray arr = loadConns(a);
            JSONObject o = new JSONObject();
            o.put("name", nm);
            o.put("host", hs);
            o.put("share", sh);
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
            if (index >= 0 && index < arr.length()) {
                arr.put(index, o);
            } else {
                arr.put(o);
            }
            call(a, "remoteSave", new Class<?>[]{JSONArray.class}, arr);
            Toast.makeText(a, "保存しました", Toast.LENGTH_SHORT).show();
            call(a, "remoteShowDialog", new Class<?>[0]);
        } catch (Exception e) {
            Toast.makeText(a, "保存できませんでした", Toast.LENGTH_LONG).show();
        }
    }

    private static String text(EditText e) {
        return e.getText() == null ? "" : e.getText().toString().trim();
    }

    private static int dp(Activity a, int v) {
        Object r = call(a, "dp", new Class<?>[]{int.class}, v);
        return r instanceof Integer ? (Integer) r : v * 3;
    }

    private static LinearLayout box(Activity a, LinearLayout parent) {
        LinearLayout b = new LinearLayout(a);
        b.setOrientation(LinearLayout.VERTICAL);
        parent.addView(b);
        return b;
    }

    private static EditText field(Activity a, LinearLayout parent, String label,
                                  String hint, String value, int inputType) {
        Object r = call(a, "remoteField",
                new Class<?>[]{LinearLayout.class, String.class, String.class, String.class,
                        int.class, int.class},
                parent, label, value, hint, inputType, 0);
        if (r instanceof EditText) return (EditText) r;
        // Fallback if the host helper changes.
        TextView t = new TextView(a);
        t.setText(label);
        parent.addView(t);
        EditText e = new EditText(a);
        e.setText(value);
        e.setHint(hint);
        e.setInputType(inputType);
        e.setSingleLine(true);
        parent.addView(e);
        return e;
    }

    private static RadioGroup radioGroup(Activity a, LinearLayout parent, String label,
                                         String[] items, int checked) {
        Object lab = call(a, "label",
                new Class<?>[]{String.class, float.class, int.class},
                label, 13f, 0xFF8A8A8B);
        if (lab instanceof View) parent.addView((View) lab);
        RadioGroup g = new RadioGroup(a);
        g.setOrientation(LinearLayout.HORIZONTAL);
        for (int i = 0; i < items.length; i++) {
            RadioButton rb = new RadioButton(a);
            rb.setText(items[i]);
            rb.setId(0x6d6600 + i);
            Object dark = getField(a, "darkMode");
            if (dark instanceof Boolean && (Boolean) dark) rb.setTextColor(0xFFDEDEDF);
            g.addView(rb);
        }
        checkRadio(g, checked);
        parent.addView(g);
        return g;
    }

    private static int checkedIndex(RadioGroup g) {
        int id = g.getCheckedRadioButtonId();
        return id < 0 ? 0 : id - 0x6d6600;
    }
    private static void checkRadio(RadioGroup g, int i) {
        g.check(0x6d6600 + i);
    }
    private static void setRadioEnabled(RadioGroup g, int i, boolean enabled) {
        View v = g.findViewById(0x6d6600 + i);
        if (v != null) {
            v.setEnabled(enabled);
            v.setAlpha(enabled ? 1f : 0.35f);
        }
    }
}
