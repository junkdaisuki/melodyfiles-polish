MelodyFiles カスタムアプリアイコン保管セット（v102 で導入、v103 でサイズ修正）
================================================================

保管日: 2026-12-09（実行115）。ユーザー指示「モバイルデータの消費を抑えたい
ので、しばらくつけずに保管しておいてほしい」により、ビルドへの同梱を停止し、
ここに保管する。ユーザーが戻すよう指示したら、この一式を decoded/res/ に
戻して復元する。

内容:
- res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png
  （48/72/96/144/192px、フォルダ絵がプレート幅の約73%になる版＝v103の形）
- res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher_foreground.png
  （108/144/216/324/432px、アダプティブ用前景。絵はキャンバスの68.2%）
- res/mipmap-anydpi-v26/ic_launcher.xml
  （adaptive-icon: 背景は白 @android:color/white、前景 @mipmap/ic_launcher_foreground）

マスターと生成スクリプトは icon-design/ 直下:
- ic_launcher_master.png（絵のマスター）
- make_icons.py（測定値と生成手順）

復元手順:
1. 上記 res/ 一式を decoded/res/ に戻す。
2. AndroidManifest.xml の application に
   android:icon="@mipmap/ic_launcher" android:roundIcon="@mipmap/ic_launcher"
   を戻す（外す前はこの形だった）。
3. res/values/public.xml に固定IDを戻す:
   <public type="mipmap" name="ic_launcher" id="0x7f030000" />
   <public type="mipmap" name="ic_launcher_foreground" id="0x7f030001" />
