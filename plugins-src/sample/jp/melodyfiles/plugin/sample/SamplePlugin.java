package jp.melodyfiles.plugin.sample;

import android.content.Context;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * MelodyFiles 拡張機能プラグインのサンプル。
 *
 * プラグインの約束事（ホスト側は DexClassLoader でこのクラスを読み、
 * リフレクションで以下の public static メソッドだけを呼ぶ）:
 *   public static String pluginName()                 … 一覧に出す名前
 *   public static String pluginDesc()                 … 一覧に出す説明
 *   public static String onEnabled(android.content.Context)
 *       … モジュールが ON にされた時に呼ばれる。戻り値の文字列がトーストで表示される。
 *       null を返した場合は何も表示されない。
 *
 * エントリクラス名はモジュール定義の "entry" フィールドで指定する。
 * プラグインファイルは classes.dex をルートに含む jar 形式。
 */
public class SamplePlugin {

    public static String pluginName() {
        return "サンプルプラグイン";
    }

    public static String pluginDesc() {
        return "この名前と説明はプラグイン側のコードから取得しています（DexClassLoader で動的ロード）";
    }

    public static String onEnabled(Context ctx) {
        String time = new SimpleDateFormat("HH:mm:ss", Locale.JAPAN).format(new Date());
        return "サンプルプラグインが有効になりました。この文はプラグイン側で生成しました（現在時刻 " + time + "）";
    }
}
