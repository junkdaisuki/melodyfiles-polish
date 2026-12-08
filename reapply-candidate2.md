# 切り分け再適用 候補(2)「タイトル/パス表示」準備メモ

## 訂正（2026-12-08 実行回 14、v11 再適用時に判明）
- 7(b)「updateModeUi での breadcrumb GONE」は誤り。v7 の updateModeUi の setVisibility は modeLabel の GONE（候補(3) 段数削減のもの）で、breadcrumb の GONE は buildBrowsePanel の作成時1箇所のみ。候補(2)は計8箇所（setTitle 7＋見出し文字列＋GONE 1）。
- 8「検索結果のタイトル」の実体は、カテゴリ完了コールバック lambda$enterCategory$54 の setTitle(p2)。
- GONE のレジスタ: v7 は v12 を使っていたが、v12 は後方の dp() 呼び出し（2714行付近）で 0xa として再利用されるため、v12 に 0x8 を入れると後方のパディングが 10dp→8dp に変わる副作用がある。v11 では v13 を使った。

作成: 2026-12-08 13:13（実行回 10、準備のみ。v9 の実機確認は 15:00〜15:10 待ちのため decoded/ には触れていない）
目的: v9 の結果が返った後、候補(2)だけを1つ入れた v10 をすぐに出せるようにする。
元データ: `backup-v7/MainActivity.smali` と現行 `decoded/smali/jp/melodyfiles/app/MainActivity.smali` の diff（`/tmp/v7-main.diff`、527行）。
注意: 現行 decoded/ は v4 APK の再展開のため、ラベル番号が backup-v7 とずれている箇所がある。適用時は行番号ではなく下記の文脈（アンカー）で探すこと。

## 候補(2)に属する変更（適用するもの。計8箇所）

1. ホーム見出し「Melody Files」→「ホーム」（.line 582 付近）
   - アンカー: `const-string v4, "Melody Files"` の直後の `const/high16 v6, 0x41900000 # 18.0f`
   - 変更: 文字列だけを `"\u30db\u30fc\u30e0"` に置き換える。
2. カテゴリ表示時のタイトル（enterCategory、.line 1423 付近）
   - アンカー: カテゴリ名の `setText` 直後、modeLabel の `iget-object` の直前。
   - 追加: `invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V`
3. プレイリスト表示時のタイトル（.line 2905 付近）
   - アンカー: `reloadPlaylistItems()` 呼び出しの直後、.line 2906 の直前。
   - 追加: `invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V`
4. loadDir のタイトル分岐（.line 1595〜1596 付近、refreshList() の直前）
   - アンカー: breadcrumb の `setText` の後、`invoke-direct {p0}, ...->refreshList()V` の直前。
   - 追加ブロック（.locals は loadDir の 5 のまま。v0/v1/v2 を使用。後続は refreshList と return のみ）:
     - currentDir と rootDir の equals 判定。等しければ「内部ストレージ」を setTitle して終了。
     - 等しくなければ currentDir.getName()。空なら getAbsolutePath() を代わりに使う。
     - 得た文字列で setTitle。ラベル名は cond_title_folder / cond_title_set / cond_title_done（loadDir 内で未使用の名前であることを適用時に確認する）。
5. アプリ一覧のタイトル「アプリ」（.line 1551 付近）
   - アンカー: アプリ一覧の注記 setText の直後。
   - 追加: `const-string v1, "\u30a2\u30d7\u30ea"` ＋ setTitle。
6. showHome のタイトル「ホーム」（.line 1319 付近）
   - アンカー: `loadHomeStats()` 呼び出しの直後。
   - 追加: `const-string v0, "\u30db\u30fc\u30e0"` ＋ setTitle。
7. パンくず（breadcrumb）の非表示（2箇所）
   - (a) buildBrowsePanel の作成時（.line 769〜770 付近）: breadcrumb の addView 直後。`const/16 v12, 0x8` ＋ `invoke-virtual {v11, v12}, Landroid/widget/TextView;->setVisibility(I)V`。v12 は当該箇所で未使用であることを確認する。
   - (b) updateModeUi（.line 1260 付近）: breadcrumb の setText 直後。`const/16 v1, 0x8` ＋ setVisibility。v1 は当該箇所で未使用であることを確認する。
   - setText 自体は残す。GONE のままテキストだけ更新される。
8. 検索結果のタイトル（.line 1449 付近）
   - アンカー: 検索結果の addAll 直後、breadcrumb の iget-object の直前。
   - 追加: `invoke-virtual {p0, p2}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V`

## 候補(2)に属さない変更（v10 には入れないもの）

- checkRow フィールド宣言・代入・GONE、「表示設定」ボタン、Lambda200（新規メソッド lambda$buildBrowsePanel$200）: 実行回7の段数削減。
- modeLabel の作成時 GONE（.line 779〜782 付近）、modeLabel のスキャン時 VISIBLE（enterCategory .line 1424 付近）: 実行回7の段数削減。
- goUp() の rootDir 判定（.line 1681 付近、2箇所）: 実行回7の戻る遷移。
- diff の 16828〜17079 行付近の大量のラベル振り直し: DSD/音量保存メソッド（実行回3の try-catch 追加）の apktool 再展開によるラベル番号の違いのみ。意味的な変更なし。再適用時は無視する。

## P7 安定性・監査メモ（実行回 10 の静的精査。未実装。次回以降の候補）

- 権限未許可時のフォルダ表示フォールバック:
  - `requestBasicPermissions()`（.line 1279〜1285）は未許可の権限を要求（requestCode 100）し、直後に `updatePermBar()` を呼ぶ。
  - `onRequestPermissionsResult()`（.line 1302〜1305）は許可・拒否にかかわらず `updatePermBar()` の後に `loadDir()` を呼ぶ。
  - `loadDir()` は listFiles() が null の場合、空の一覧を表示するだけ（.line 1588 の null チェックは既存）。拒否時に一覧が空になる理由の説明はない。
  - ただし `updatePermBar()` が未許可時に permBar を表示したままにするため、完全に無言ではない。フォールバック自体は存在する。
  - 候補: 拒否時に loadDir() ではなく onRequestPermissionsResult() 側で「権限がないため表示できない」旨のトーストを出す。listFiles null には I/O エラー等ほかの原因もあるため、loadDir() 内での判定は避ける。
- DSD 再生失敗時のフォールバック:
  - OnErrorListener（lambda$playAt$89、.line 2280〜2287）は DSF/DFF を区別した専用トーストを出し、setPlayUi(false) で停止する。エラーは消費（true を返す）している。
  - 候補: DSD エラー時に次の曲へ自動で進む。ただし挙動の変更になるため、実機確認と合わせて判断する。現状は「止まって理由を表示する」が仕様として成立している。
- どちらもクラッシュ要因ではなく、実機での再現確認が必要な改善候補。v9 の切り分けが終わるまで実装しない。
