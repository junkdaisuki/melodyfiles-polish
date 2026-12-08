# P4 上部バー目標形 — 実装準備メモ（実行回18、2026-12-08 15:55）

目的: ユーザー指示 14:22「上部は濃色の1本バー: 左ハンバーガー、中央フォルダ名、右に検索・並び替え・オーバーフロー。バーの下にパンくず行」への到達。v14 の実機確認待ちのため、この回は実装せず調査と設計のみ。

## 現状（v14 時点、decoded/ 調査済み）

- テーマは `@android:style/Theme.Material.Light`（AndroidManifest.xml:13）。システム ActionBar 付き。Toolbar ウィジェットなし、オプションメニューなし（onCreateOptionsMenu / onOptionsItemSelected は存在しない）。
- v13 で `applyActionBarTheme()`（onCreate で buildUi() 直後に呼ぶ。ActionBar 背景を 0xFF0F4C5C の ColorDrawable に）と `setTitle(CharSequence)` オーバーライド（白の ForegroundColorSpan 付き SpannableString に包んで super へ渡す）を追加済み。タイトルは左寄せのまま。
- 閲覧画面の構成（buildBrowsePanel、.line 750〜）: ナビ行（「ホーム」ボタンは GONE 済み、「↑上へ」、パンくず）、検索欄（EditText、常時表示、ヒント「このフォルダ内を検索」）、ボタン行（横並び・折り返しなし）、モード注記行（GONE）、チェックボックス行（GONE、「表示設定」ボタンで開閉）、一覧。
- ボタン行の内容（.line 798〜825）: 「音楽モードへ」(modeButton, Lambda95)、「並び替え: 名前」(sortButton, Lambda96)、「表示: リスト/グリッド」(gridToggleButton, Lambda97)、「＋ 新規フォルダ」(Lambda98, showNewFolderDialog)、「★ ブックマーク」(Lambda99)、「表示設定」(Lambda200)。
- btn() ヘルパー（.line 286〜）: 角丸の薄灰背景＋金文字（0xFFFFB300 相当）の Button を作る。バー用のアイコンボタン（白文字・透明背景）には別ヘルパーか個別の色指定が必要。
- パンくずは v13/v14 で「🏠 > 📁 フォルダ名」の短縮形・タップでホームへ（Lambda201）。絵文字は実機で表示確認済み（v13 のスクリーンショット）。
- ごみ箱機能はアプリ内に存在しない（smali・strings.xml に trash/ごみ箱なし）。ドロワーに入れる場合は「未実装」と明記するか、対象外とする。

## 実装設計（smali で可能な範囲）

### 塊A: カスタム ActionBar ビュー（最優先・核）
- 新規ヘルパー `buildActionBarCustomView()` を追加し、onCreate で applyActionBarTheme() の直後に呼ぶ。
- 構成: 横向き LinearLayout（MATCH_PARENT）＋「☰」ボタン（左）＋タイトル TextView（weight 1、gravity CENTER、文字色白、singleLine＋末尾省略）＋「🔍」ボタン＋「⇅」ボタン＋「⋮」ボタン（右）。
- `getActionBar().setDisplayShowCustomEnabled(true)`＋`setCustomView(view, LayoutParams(MATCH_PARENT, MATCH_PARENT))` で差し込む。`setDisplayShowTitleEnabled(false)` でシステムタイトルを隠す。
- v13 の setTitle オーバーライドは、カスタムのタイトル TextView があればそちらへ setText し、無ければ従来通り super へ渡す形に書き換える。setTitle 呼び出しは invoke-virtual のため全箇所が新経路に来る。
- 注意: ActionBar の高さはシステム既定（約56dp）。カスタムビューの縦方向は MATCH_PARENT で埋める。中央寄せは weight 付き TextView の gravity CENTER で実現する。

### 塊B: ハンバーガー → ドロワー代替ダイアログ
- DrawerLayout の導入はルート階層の組み替えが必要で smali では危険なため、代替として AlertDialog の一覧で代用する（既存の showSelectionMore 系のダイアログ形式を流用）。
- 項目案: ホーム（showHome）、内部ストレージ（openDir(rootDir)）、ダウンロード（Download ディレクトリへの openDir。経路は要確認。カテゴリ「ダウンロード」の既存処理を流用できるか調査する）、設定（既存の設定画面があれば。無ければ外す）。
- ごみ箱は機能自体がないため入れない。WORKLOG に明記する。

### 塊C: バー右側アイコンの結線
- 🔍: searchBox の表示/非表示を切り替える。アイコン化に合わせて searchBox は初期 GONE にする（切り替えはこの塊と同時に）。
- ⇅: 既存の sortButton と同じ処理（Lambda96 の先にあるソート切替）を呼ぶ。新規ラムダは作らず、既存の合成メソッドを直接呼ぶ形を検討する。結線方法は実装時にレジスタを確認する。
- ⋮: AlertDialog に残りの操作を集約する（新規フォルダ、ブックマーク、表示設定、モード切替）。既存の Lambda98/99/200/95 の先の処理を呼ぶ。ダイアログ項目のタップから呼ぶため、新規の合成メソッドが1つ必要になる見込み。

### 塊D: 画面内ボタン行の整理（塊A〜Cの確認後に実施）
- バーに機能が移った後、画面内のボタン行（モード/並び替え/表示/新規/ブックマーク/表示設定）を削るか、残すかを決める。いきなり全削除せず、まず重複するものから1つずつ GONE にして実機確認する。
- 検索欄の常時表示も、🔍アイコンへの移行が確認できてから GONE 化する。

### 塊E: 配色の仕上げ（P4 本体と合わせて）
- バー背景は v13 の 0xFF0F4C5C を継続。アイコンボタンの文字色は白。タイトル白は setTitle オーバーライド経由で維持。
- 白基調の背景・黄色フォルダアイコン等の本格的な配色変更は別途 P4 の残件として扱う（FileAdapter のアイコン描画は Ui クラス経由の見込み。要調査）。

## リスクと切り分け
- カスタムビュー導入は onCreate 時に一度だけ走るため、失敗すれば起動時クラッシュになる。v9 の教訓通り、塊Aだけを1本のビルドにして実機確認する。塊B/C はその後に1つずつ。
- setTitle オーバーライドの書き換えは全タイトル表示に影響する。カスタム TextView が null の場合のフォールバック（super へ渡す）を必ず残す。
- アイコン文字（☰ 🔍 ⇅ ⋮）の表示は端末フォント依存。🏠📁 は実機で表示確認済みだが、☰（U+2630）・⋮（U+22EE）は未確認。表示されない場合は「≡」「...」等の代替文字にする。

## 未調査（実装時に確認する）
- ダウンロードフォルダへの openDir 経路（カテゴリ処理の流用可否）。
- 設定画面の有無（ドロワー項目に入れるか）。
- ⇅・⋮ の結線先となる既存合成メソッドの正確な名前と引数。
- FileAdapter のフォルダアイコン描画（Ui クラス経由か）の詳細。P4 配色の残件用。

## 調査結果（実行回19、2026-12-08 16:25）— 上記4件をすべて解決

### 1. ダウンロードフォルダへの openDir 経路 — 解決
- onTileClicked の :pswitch_7（.line 1371〜1372）がそのまま使える。`Environment.getExternalStoragePublicDirectory(DIRECTORY_DOWNLOADS)` → `openDir(File)` の3命令だけ。カテゴリ処理（enterCategory）は通らない。ドロワーの「ダウンロード」項目はこの経路を直接呼ぶ。
- 同じ取得方法はホーム統計（lambda$loadHomeStats$1、.line 472）でも使われており、実績のある経路。null ガードは openDir 側に任せる形でよい（タイル側もガードなし）。

### 2. 設定画面の有無 — アプリ内設定画面は存在しない。ドロワーから外す
- openHomeSettings() はシステムの HOME_SETTINGS インテント（ホームアプリ変更画面を開くだけ）。openAppSettings(I) は他アプリのシステム設定画面。openAllFilesSettings() は全ファイルアクセスのシステム設定。いずれもアプリ内の設定画面ではない。
- 結論: ドロワーに「設定」項目は入れない。代替として openAllFilesSettings を入れる案もあるが、権限設定の直行でドロワーの趣旨に合わないため見送る。

### 3. ⇅・⋮ の結線先 — 合成メソッド名を確定
- ボタン行の結線（buildBrowsePanel、.line 801〜819）: モード切替 Lambda95 → `lambda$buildBrowsePanel$11`（musicMode トグル→updateModeUi→refreshList）、並び替え Lambda96 → `$12`（sortMode を 0→1→2→0 に循環、sortButton の表示更新、refreshList）、表示切替 Lambda97 → `$13`、新規フォルダ Lambda98 → `$14`（showNewFolderDialog() のみ）、ブックマーク Lambda99 → `$15`（addBookmark(currentDir)）。
- $11/$12/$14/$15 は引数 View を実質使わない（$11/$12 は p1 をスクラッチとして先頭で上書き、$14/$15 は .locals 0）。アイコンボタンから新規ラムダを作らず、既存の合成メソッドへ invoke-direct で直接呼ぶ形が取れる。p1 には null を渡してよい。
- ⋮ オーバーフローは新規の合成メソッドが1つ必要（ダイアログ項目タップ→各処理へ振り分け）。既存の showSelectionMore 系の AlertDialog 形式を流用する。
- チェックボックス行の結線も確認済み: $16（showHidden→loadDir/applyFilter）、$17（recursive→条件付き loadDir）。

### 4. FileAdapter のフォルダアイコン描画 — 絵文字テキスト。Ui クラスに描画土台あり
- フォルダアイコンは Drawable ではなく絵文字テキスト。FileAdapter.getView（.line 3091）で「📁 」（\ud83d\udcc1）を access$2900（MainActivity の TextView 生成ヘルパー、13sp）で作った TextView に入れている。行の背景色は setBackgroundColor(-0xefeff0)。音声行は 💿（\ud83d\udcbf）、マイク行は 🎤（\ud83c\udfa4）。
- 「黄色フォルダ」への寄せ方: 📁 は端末フォント依存で既に黄色く表示される場合が多い。変えるなら Ui.circle() の黄色丸背景に 📁 を載せるか、行背景色を黄色系（例 0xFFFFF3CD）に変える。Ui クラスには circle()/rounded()/roundedStroke()/badge()/button() が揃っており、描画素材の土台はある。
- 選択時ハイライトは getView 内で -0xd5e000（ダーク時）/-0x1c0d03（ライト時）に切り替えている。P4 配色で触る場合はここも対象。
