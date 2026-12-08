# P5 性能 — 静的監査メモ（実行回19、2026-12-08 16:25）

目的: P5「スキャンとサムネイルの無駄削減」の候補を、decoded/ の静的調査だけで洗い出す。v14 の実機確認待ちのため、この回は実装せず調査のみ。

## 既に良い点（手を入れない）

- サムネイルのデコードは適正。`decodeSampled` / `decodeSampledFile` は inJustDecodeBounds → calcSampleSize → inSampleSize の二段階で、原寸デコードをしていない。
- サムネイルキャッシュあり。`thumbCache`（HashMap）はコンストラクタで初期化され、画像の読み込み時に参照される。
- ホーム統計はバックグラウンド。`lambda$loadHomeStats$1` が別スレッドで listFiles（Download 件数など）を数えており、ホーム表示を塞がない。
- 音声情報の読み込みはバックグラウンド。refreshList が allItems のコピーと共に Thread（Lambda74）を立てており、AudioInfo の解析は UI スレッド外。
- loadDir は単階層。音楽モード＋再帰 OFF 時は currentDir の listFiles 1回だけ。隠しファイル等の絞り込みはメモリ上のフィルタ。

## 候補（効果の大きい順）

### 候補1: FileAdapter.getView が convertView を使わず毎回 View を作り直す（最優先）
- getView（FileAdapter.smali、.line 3069〜）は引数 p2（convertView）を一度も参照しない。行ごとに LinearLayout＋TextView 数個を new している。
- スクロールで何百行も作り直すため、GC とレイアウトコストが大きい。ListView の再利用（p2 が null の場合だけ生成し、ある場合は中身だけ更新）が定石。
- ただし getView は .locals 17 の大きなメソッドで、行レイアウトの組み立てと選択ハイライト・サブ行生成が絡む。ViewHolder 化は smali では手数が多く、切り分けの規律（1変更ずつ・実機確認）に従い、単独のビルドで入れる。v9 のサブ行クラッシュの教訓があるため、getView の改変は表示系の回帰確認を別途行う。

### 候補2: infoFor の indexOf が行ごとに線形走査（O(n²)）
- FileAdapter.infoFor（.line 3190〜）は `audioFiles.indexOf(file)` で位置を探し、`audioInfos.get(index)` で AudioInfo を取る。getView のたびに全リストを線形走査するため、音声 N 件の一覧表示で O(N²) の File.equals 比較になる。
- 改善案: File→AudioInfo の Map を refreshList 時に1回作る。smali では HashMap の put/get 追加で済む見込み。候補1と別ビルドで入れる。

### 候補3: 再帰スキャン（collectAudioRecursive）が UI スレッドで走る
- loadDir（.line 1585）は音楽モード＋再帰 ON のとき collectAudioRecursive を直接呼ぶ。loadDir の呼び出し元はすべて UI ハンドラからの invoke-direct（10箇所確認）で、バックグラウンド化されていない。
- 大きなフォルダツリーで一覧表示が固まる。改善案: refreshList の Thread（Lambda74）と同じ形で、再帰収集だけを別スレッドに移し、完了後に UI スレッドで表示する。ただし表示タイミングと選択状態の扱いが変わるため、挙動の変更になる。実機での体感を確認してから判断する。

### 候補4: thumbCache の退避が全消去（120件超で clear）
- thumbCache は素の HashMap で、上限 120 件（0x78、.line 2949）を超えると `clear()` で全消去する。熱いエントリまで消えるため、スクロールで再デコードが起きやすい。
- 改善案: LRU 的な退避（古いものから数件だけ除去）にする。ただし HashMap のままでは順序が取れないため、LinkedHashMap への置き換えか、put 時のサイズ確認で先頭数件を除去する形になる。効果はグリッド表示時のみで、候補1・2より後回し。

### 候補5: 検索のキー入力ごとに全件走査（デバウンスなし）
- 検索欄の TextWatcher（MainActivity$2）は onTextChanged から access$1500 → applyFilter() を直接呼ぶ。デバウンスも遅延もない。
- applyFilter（.line 1839〜）は displayItems を clear し、allItems を全走査して getName().toLowerCase()＋startsWith で絞る。キー入力のたびに全件の toLowerCase が走る。
- 改善案: 入力後 200〜300ms の遅延実行（Handler.postDelayed＋removeCallbacks）にする。ただし Handler の扱いと、遅延中の表示が一瞬遅れる体感の変化がある。候補1〜3の後で検討する。

## 実装順の案
1. 候補1（convertView 再利用）— 単独ビルド＋実機確認
2. 候補2（infoFor の Map 化）— 単独ビルド＋実機確認
3. 候補3（再帰スキャンのバックグラウンド化）— 体感確認の上で判断
4. 候補4（thumbCache の LRU 化）— グリッド表示の体感次第
5. 候補5（検索デバウンス）— 候補1〜3の後

## 触らないもの
- decodeSampled / decodeSampledFile のサンプリング（既に適正）。
- loadHomeStats のバックグラウンド化（既に適正）。
- collectAllFiles の上限ガード（p4 による件数上限あり、再帰の深さ制限の形で既に守られている）。

## 候補3の所見（実行回49、2026-12-08）

- loadDir は音楽モード＋再帰ON のとき collectAudioRecursive を UI スレッドで同期実行し、その後段で refreshList へ進む作り。バックグラウンド化には「収集完了後に UI スレッドで refreshList」という非同期境界の新設が必要で、加えて収集中のフォルダ移動・カテゴリ遷移に対する世代管理（古い収集結果が新しい表示を上書きしない仕組み）が要る。loadDir 冒頭の exitSelection、スクロール位置リセットのキー判定、音源カテゴリ側の既存スキャンスレッドとの整合も絡むため、構造変更として大きい。
- 今回は実装しない。大きなツリーで固まる体感が実機で顕在化したら、単独の回で扱う。
- 実施状況: 候補1（実行48）、候補2（実行48）、候補4（実行49: LinkedHashMap ベースの LRU 化＝LruThumbCache、アクセス順で上限120件、clear() 全消去を廃止）、候補5（実行49: 検索デバウンス 250ms、Handler.postDelayed＋removeCallbacks）。
