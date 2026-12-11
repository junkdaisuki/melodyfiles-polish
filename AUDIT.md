# P0 監査 — MelodyFiles 3.2 (jp.melodyfiles.app, versionCode 5)

監査日: 2026-12-08（実行回 1/16）
対象: ~/workspace/MelodyFiles-polish/decoded/（MelodyFiles_3.2_usb.apk を apktool 2.11.1 で再展開）
規模: MainActivity.smali 23,431行 / smali 137ファイル / res は values/strings.xml と public.xml のみ（レイアウトXMLなし、UIは全てコード生成）

## 1. 画面構成（単一 Activity 構成）

| パネル | 構築メソッド | 内容 |
|---|---|---|
| ホーム | buildHomePanel() | カテゴリ入口、ストレージ表示（updateStorageBar / StatFs）、ブックマーク、プレイリスト |
| ブラウズ | buildBrowsePanel() | フォルダ一覧（FileAdapter）、パンくず（breadcrumb）、並び替え、表示切替（grid_mode）、検索・フィルタ |
| プレイヤー | buildPlayerPanel() | 再生、シーク、イコライザー、歌詞表示、リピート、サイレントDAPモード |
| DAP | buildDapPanel() | DAP再生画面（全画面相当）、ジャケット表示 |
| 画像 | buildImagePanel() | 画像グリッド（ImageGridAdapter）、画像ビューア |
| テキスト | buildTextPanel() | テキストビューア（512KB制限あり） |
| アプリ一覧 | showApps() | インストール済みアプリ一覧（AppAdapter） |

- 戻るキー: onBackPressed() は画像→テキスト→DAP→選択モード解除→上の階層→終了の順に処理済み。ファイルマネージャー+の「戻る=上の階層」と概ね一致。
- 選択モード: enterSelectionMode / exitSelection / updateSelectionBar あり。長押し選択あり（lambda$buildBrowsePanel$29/31 が長押しハンドラ）。
- 下部バー: 選択バー・貼り付けバー・権限バーの3種が画面下部に表示される（updateSelectionBar / updatePasteBar / updatePermBar）。

## 2. 機能一覧

- ファイル操作: コピー/移動（切り取り）/貼り付け、削除（再帰）、名前変更、新規フォルダ、ZIP圧縮/展開、共有（ShareProvider / FileProvider）
- カテゴリ: ダウンロード/画像/音声/ビデオ/文書/アプリ、最近（CAT_RECENT）/最大（CAT_LARGEST）/汎用（CAT_GENERIC）
- 音楽: 再生（MediaPlayer）、プレイリスト（.m3u 書き出し対応）、ブックマーク、歌詞（.lrc）、イコライザー＋バスブースト、Hi-Res表示（FLAC/DSD/AIFF/WAV パーサ内蔵）、ジャケット（artwork.jpg/cover.jpg 等）
- 並び替え: 名前/日付/サイズ（SORT_NAME/DATE/SIZE）。表示: リスト/グリッド切替あり
- 隠しファイル表示トグル、サブフォルダ検索（音声）、グループ表示（フォルダ/アルバム/アーティスト）
- FTPサーバー: ポート2121、匿名ログイン可（FtpServer.smali 266行）。起動中はアプリ終了で停止
- USB/SD: UsbRoots.smali（632行）で USB・SD ルート検出。MANAGE_EXTERNAL_STORAGE（全ファイルアクセス）対応。HOME アプリとしても登録可（HOME カテゴリあり）
- その他: サイレントDAPモード（通知・着信・アラーム音ミュート、音量保存/復元）、画面ON維持、DSD非対応警告

## 3. 文字列・文言の棚卸し

- res/values/strings.xml は app_name（Melody Files）のみ。表示文字列は全て smali 内 const-string（MainActivity 543箇所）。
- 日本語文言は概ねです・ます調で統一されている。混在する表記ゆれ:
  - 「ファイルマネージャー × ハイレゾDAP v3.2」（タイトル文字列）
  - 絵文字アイコン（🎵 📁 📌 🔀 🔁 など）と記号（▶ ⏹ ★ ♪ ✂ など）の混在
  - 「DAP / 設定」「DAP PLAYER」「DAP画面」など DAP 表記の重複
  - 一部英語残存: "Playlists", "OFF/ON", "DIRECT", "FTP", "ZIPファイル" など
- 文言量が多いため P5 で一覧化して統一する（対象: 約150のユニーク表示文字列）。

## 4. テーマ・色

- テーマ: Theme.Material.Light（マニフェスト）。ダーク系の色定数も併存（COL_BG=-0x1000000=黒、COL_PANEL、COL_TEXT など）とライト系（COL_L_BG / COL_L_CARD / COL_L_ACCENT=-0xe1771b=青）が混在。
- Ui.smali（269行）に badge / button / circle / rounded / roundedStroke の共通ヘルパーあり。色付き丸アイコンは Ui.circle で実現可能。
- 現状のホームは「ファイルマネージャー+」の白基調＋青アクセント＋丸アイコンタイルとは異なり、ダーク寄りの配色。P2/P5 で寄せる。

## 5. ファイルマネージャー+ との差分リスト

| 目標（ファイルマネージャー+） | 現状 | 差分 |
|---|---|---|
| ストレージ使用量バー（円グラフ/バー＋空き表示） | updateStorageBar あり（StatFs で取得） | 表示形式・配置の確認が必要。P2で見直す |
| カテゴリタイルのグリッド配置・色付き丸アイコン | ホームはボタン列（btn/btnBlue/btnLight） | タイル化・丸アイコン化が必要。P2 |
| パンくず風パス表示 | breadcrumb TextView あり | 段差・タップ移動の確認。P3 |
| リスト行（アイコン＋名前＋日付/サイズ） | FileAdapter あり | 行レイアウトの磨き込み。P3 |
| 並び替え・表示切替の導線 | あり（ダイアログ/トグル） | 導線の位置・見た目を目標へ。P3 |
| 長押し=選択モード | あり | 選択時の視覚フィードバックを確認。P4 |
| 下部アクションバー（コピー/移動/削除/共有/その他） | 選択バーあり | 項目・配置を目標へ。P4 |
| タップ=開く、戻る=上の階層 | 概ね一致 | 概ね一致。P8で最終確認 |
| 日本語文言の統一 | です・ます調が主体、表記ゆれあり | P5で統一 |
| サムネイル・スキャンの効率 | thumbFor / artCache あり、キャッシュ有り | 無駄の有無を計測。P6 |

## 6. 安定性リスク（P1 候補）

1. listFiles() の null 返却: collectAllFiles 系（2061行付近）は null チェックあり。ただし他の箇所（7507/7638/7839/8268/10608/20920行）も要確認。権限のないフォルダで null になる可能性。
2. 権限: MANAGE_EXTERNAL_STORAGE 未許可時のフォルダ表示・コピー失敗時のメッセージはあるが、フォルダを開けない場合のフォールバック表示を確認する。
3. ライフサイクル: onDestroy で MediaPlayer / Equalizer / FtpServer の解放を確認する（P1で精査）。
4. テキストビューア 512KB 制限: 大きいファイルは読めない旨のメッセージあり。仕様として残すか P1/P5 で扱う。
5. FTPサーバー: 匿名・ポート2121固定。LAN内公開のため P1 で停止忘れ対策（通知・自動停止）を確認する。
6. DSD再生: 端末非対応の可能性を警告する文字列あり。再生失敗時のフォールバックを確認する。
7. サイレントDAPモード: 音量の保存/復元に一部失敗する旨の文字列あり（「一部の音量を復元できませんでした」）。P1で精査。

## 7. 構造上の制約（smali/リソース改造の範囲）

- レイアウトXMLが存在しないため、UI変更は全て smali の View 生成コード編集で行う。新規レイアウトXMLの追加は apktool のリソース再構築で可能だが、ID 採番の整合に注意。
- 描画は Ui.smali のヘルパーに集約されており、色・角丸・丸アイコンの変更はここを触ると波及が大きい。P2/P5 で段階的に行う。
- P7（拡張機能レポジトリ）は DexClassLoader 方式を本命とする。MainActivity が単一 Activity のため、拡張画面はダイアログ/パネル追加で実現する見込み。
- USB対応（UsbRoots、MANAGE_EXTERNAL_STORAGE、usbRoot）は既存機能として維持する。P1〜P8 の全変更で回帰確認する。

## 8. P1 以降への申し送り

- P1: 上記 6. の 1〜3 を精査し、listFiles null・権限・onDestroy 解放の修正を行う。
- P2: ホーム画面のタイル化。buildHomePanel() と Ui.circle / Ui.rounded を中心に編集。
- P3: FileAdapter の行レイアウトと breadcrumb。並び替え導線の見直し。
- P4: 選択バーの項目・配置。長押し選択の視覚フィードバック。
- P5: 約150の表示文字列の表記統一（smali 内 const-string の置換）。色・余白の最終調整。
- P6: スキャン（collectAllFiles / collectAudioRecursive）とサムネイル（thumbFor / artCache）の無駄削減。
- P7: 拡張機能レポジトリ。DexClassLoader 方式の可否を先に検証する。
- P8: 全ビルド検証、変更履歴まとめ、最終APK納品。

## 9. 機密・権利監査（2026-12-11、整理タスク Phase 2）

対象: GitHub スナップショット対象の全249パス（decoded/、backup-v7/、plugins-src/、icon-design/、ルート直下の各ドキュメントと decompile.log）。非破壊の走査のみで、ファイルは変更していない。

- APIキー・トークン・秘密鍵・署名鍵: 検出なし。APIキー／トークン／パスワード形式の代入、秘密鍵ブロック、GitHub トークン形式、AWS アクセスキー形式はいずれも0件。keystore 本体（*.keystore、*.jks）は対象に含まれていない。
- 個人パス情報: decompile.log に apktool フレームワークのパス `/root/.local/share/apktool/framework/1.apk` が1件。PLAN.md に署名鍵の置き場所（~/workspace/MelodyFiles/debug.keystore）の記載が1件。いずれも鍵そのものや認証情報ではない。
- 第三者コード・権利: decoded/ と backup-v7/ は、対象アプリ MelodyFiles 本体の展開・退避であり、第三者のプロプライエタリコードを含む。これは 2026-12-08 のユーザー指示「ファイルマネージャーの開発の全てをGitHubに上げて」に基づき公開リポジトリへ上げている既存の状態で、本監査で新たに見つかった混入ではない。外部SDKの新規混入は検出なし。
- 結論: 新規の重大な懸念は無し。既存の公開範囲（decoded/ 等の公開）はユーザー判断の範囲として維持し、本タスクでは変更しない。懸念として扱う場合は、修正・履歴操作の前にユーザーの承認を得る。
