# 切り分け再適用 候補(3)「段数削減」＋候補(4)「戻る遷移」準備メモ

作成: 2026-12-08 13:28（実行回 11、準備のみ。v9 の実機確認は 15:00〜15:10 待ちのため decoded/ には触れていない）
目的: v9→v10（候補(2)）の結果が返った後、候補(3)だけを1つ入れた v11、候補(4)だけを1つ入れた v12 をすぐに出せるようにする。
元データ: `backup-v7/MainActivity.smali` と現行 `decoded/smali/jp/melodyfiles/app/MainActivity.smali` の diff（`/tmp/v7-main-cand3.diff`、527行。実行回 10 の `/tmp/v7-main.diff` と同一内容）。
注意: 現行 decoded/ は v4 APK の再展開＋FileAdapter のみ v5 相当のため、MainActivity の行番号は diff の左側（現行）と一致する。適用時は行番号ではなく下記の文脈（アンカー）で探すこと。

## 候補(3)に属する変更（v11 に入れるもの。計7箇所＋新規ファイル1つ）

段数削減は部品が互いに依存する（checkRow・表示設定ボタン・Lambda200・modeLabel の GONE が1つの仕組み）ため、1つの塊としてまとめて再適用する。分割しない。

1. checkRow フィールド宣言
   - アンカー: `.field private final handler:Landroid/os/Handler;` の直後（現行 288行目）。
   - 追加: `.field private checkRow:Landroid/widget/LinearLayout;`（v7 と同じ位置。hiddenCheck の直前）。
2. modeLabel の作成時 GONE（buildBrowsePanel、.line 779〜782 付近）
   - アンカー: `browseRoot` への modeLabel の `addView` 直後、`.line 782` の `new-instance v1, Landroid/widget/EditText;` の直前。
   - 追加: `const/16 v11, 0x8` ＋ `invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V`。v10 は modeLabel、v11 は直前の setPadding で使い終わっており、直後も move-result の上書き対象のため安全（buildBrowsePanel は .locals 16）。
3. 「表示設定」トグルボタン（buildBrowsePanel、.line 819〜820 付近）
   - アンカー: ブックマークボタン（v8）の `setOnClickListener` 直後、`.line 820` の `iget-object v10, ...->chromeBtns` の直前。
   - 追加ブロック（v10/v11 を使用。挿入点では v8 がブックマークボタン、v2 が別ボタンで、v10/v11 は空き）:
     - `const-string v11, "\u8868\u793a\u8a2d\u5b9a"` → `btn()` で Button を作り v11 へ。
     - `new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda200;` → コンストラクタ → `setOnClickListener`。
     - chromeBtns へ add、ボタン行（v1）へ addView。
   - 注意: 実行回7の v7 ビルド時、この種の const/4 の範囲外で apktool エラーが出たことがある。ここは const-string と new-instance のみで const/4 は使わない。
4. checkRow の保存と GONE（buildBrowsePanel、.line 861〜865 付近）
   - アンカー: チェックボックス行（v1）の `browseRoot` への `addView` 直後、`.line 865` の `new-instance v1, Landroid/widget/LinearLayout;`（pasteBar）の直前。
   - 追加: `iput-object v1, v0, ...->checkRow:Landroid/widget/LinearLayout;` ＋ `const/16 v2, 0x8` ＋ `invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V`。v2 は直前の chromeBars への add で使い終わっており、直後も move-result の上書き対象のため安全。
5. modeLabel のスキャン時 VISIBLE（enterCategory、.line 1423〜1424 付近）
   - アンカー: 「スキャン中です…」の setText 直後、`.line 1424` の `new-instance v0, Ljava/lang/Thread;` の直前。
   - 追加: `const/4 v1, 0x0` ＋ `invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V`。v0 は modeLabel、v1 は setText に使った文字列で使い終わっており、直後も move-object の上書き対象のため安全（enterCategory は .locals 8）。
   - 意味: カテゴリのスキャン中だけ modeLabel を一時表示し、スキャン完了後の loadDir → updateModeUi で再び隠れる。
6. modeLabel の updateModeUi での GONE（updateModeUi、.line 1257〜1260 付近）
   - アンカー: modeLabel の setText（`:goto_1` の直後）直後、`.line 1260` の `applyBrowseTheme()` 呼び出しの直前。
   - 追加: `const/16 v1, 0x8` ＋ `invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V`。v0 は modeLabel、v1 は setText に使った文字列で使い終わっているため安全（updateModeUi は .locals 3）。
   - 注意: const/4 は範囲外（0x8 は -8〜7 の範囲外）なので const/16 を使うこと。実行回7で同じミスでビルドが1回失敗している。
7. 合成メソッド lambda$buildBrowsePanel$200（新規メソッド）
   - アンカー: `.method synthetic lambda$buildBrowsePanel$11$...`（現行 18890行目）の直前。
   - 追加: backup-v7 の MainActivity.smali 19010行目付近のメソッド全文（.locals 2、checkRow の null チェック付きトグル。表示中なら GONE、非表示なら VISIBLE）。
   - 新規ファイル: `backup-v7/MainActivity$$ExternalSyntheticLambda200.smali`（34行）を `decoded/smali/jp/melodyfiles/app/` へコピーする。既存の Lambda109 までと衝突しない番号（200）であることを確認済み。現行 decoded/ に Lambda200 の参照は存在しない。
   - 注意: このメソッドはクリック時のみ動作し、起動時には走らない。v5〜v7 のクラッシュ切り分けでは、Lambda200 が原因候補の1つとして残っている。v11 で落ちた場合はこの塊が疑わしい。

## 候補(4)に属する変更（v12 に入れるもの。計1箇所）

- goUp() の rootDir 判定（現行 10111〜10145行目、.locals 2）
  - アンカー1: `:cond_1` の直後、`currentDir` の `getParentFile()` の直前。追加: rootDir との equals 判定。等しければ `:cond_3` へ（showHome）。
  - アンカー2: `.line 1681` の `if-eqz v0, :cond_2` の直後。追加: 親フォルダと rootDir の equals 判定。等しければ `:cond_3` へ。
  - 追加: `loadDir()` 呼び出しの後に `return-void`、末尾に `:cond_3` → `showHome()` → `return-void`。
  - 使用レジスタは v0/v1 のみで .locals 2 の範囲内。USB ストレージ側は rootDir とは別系統のため従来通り。
  - 意味: 第一階層のフォルダから戻る/上へ行く場合、内部ストレージのルート一覧を経由・表示せずホームへ返す。

## 候補(3)(4)に属さない変更（v11・v12 には入れないもの）

- 候補(2)タイトル/パス表示の8箇所: reapply-candidate2.md を参照。v10 で先に入れる。
- diff の 16828〜17079 行付近の大量のラベル振り直し: 実行回3の try-catch 追加による apktool 再展開時の番号の違いのみ。意味的な変更なし。再適用時は無視する。
- FileAdapter のリスト行コンパクト化: v9 で再適用済み。現行 decoded/ に入っている。

## 再適用時の検証手順（v11・v12 共通）

- ビルド後、成果物の再展開で上記の箇所が dex に入っていることを確認する（実行回 4〜9 と同じ手順）。
- v11 は段数削減だけ、v12 は goUp だけが入った状態にする。他の変更を積まない。
- 実機確認は 15:00〜15:10 の休憩時間帯に1本ずつ。結果が返るまで次を積まない。
