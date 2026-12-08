# 切り分け再適用 候補(5)「ストレージカード導線」準備メモ

作成: 2026-12-08 13:43（実行回 12、準備のみ。v9 の実機確認は 15:00〜15:10 待ちのため decoded/ には触れていない）
目的: v9→v10（候補(2)）→v11（候補(3)）→v12（候補(4)）の結果が返った後、候補(5)だけを1つ入れた v13 をすぐに出せるようにする。
元データ: v5 APK と v4 APK を apktool で再展開した MainActivity.smali の diff（`/tmp/v5d`・`/tmp/v4d`。diff は 8行のみ）。

## 候補(5)の内容（v5 実行回5の塊1と同一）

ホームのストレージカード（内部ストレージ・使用率・バー）をタップで内部ストレージのルート一覧を開く。ファイルマネージャー+ のストレージカード→フォルダ遷移の流儀。

### 挿入するコード（v5 と同一。現行 decoded/ の buildHomePanel、ファイル 4576行目直後）

アンカー: `.line 616` の `invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V`（ストレージカード v4 をホームルート v1 へ追加）の直後、`.line 619` の `const-string v2, "カテゴリ"` の直前。

```smali
    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda49;

    const-string v6, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-direct {v2, v0, v6}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda49;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
```

タイル側と同じ Lambda49（コンストラクタは `(MainActivity, String)`、f$1 にタイル名を保持）を流用し、文字列「内部ストレージ」を渡す。新規クラスは作らない。

### 動作の確認（呼び出し経路を静的に追跡済み）

- タップ → `Lambda49.onClick` → `lambda$buildHomePanel$4` → `onTileClicked("内部ストレージ")`
- `onTileClicked` は hashCode の sparse-switch で「内部ストレージ」を p1=0 にし、packed-switch（先頭 0x0）の 0番目 `:pswitch_9` へ進む
- `:pswitch_9` は `iget-object rootDir` → `openDir(rootDir)`。タイル「内部ストレージ」と完全に同じ遷移。USB 側には触れない。

### レジスタ安全性（挿入点。buildHomePanel は .locals 20）

- v0 = this（MainActivity）。コンストラクタ引数として使う。範囲内・生存中。
- v2: 直前は storageText の TextView（.line 614 で move-result、iput、.line 615 で addView 済み）。挿入後は .line 619 で `const-string v2` により読む前に上書きされる。安全。
- v6: 直前は `.line 614` の `label(String, float, int)` の float 引数。挿入後は .line 622 で `const-string v6, "内"` により読む前に上書きされる。安全。
- v4: ストレージカードの LinearLayout 本体。setOnClickListener の対象。生存中。
- v5 APK はこの状態で apktool ビルド・d8・dexdump ともに正常終了していた（実行回5の記録）。

## クラッシュ切り分けにおける候補(5)の位置づけ

- v5（リスト行＋カード導線）は実機で起動時クラッシュしたが、v6（カード導線を差し戻し、タイトル/パス表示を追加）もクラッシュした。つまりカード導線が無くても落ちるため、カード導線はクラッシュの必要条件ではない。疑いは弱まっている。
- v5 のクラッシュ原因は、リスト行（v9 で切り分け中）か、カード導線か、その組み合わせかのいずれか。v9 が起動すればリスト行は無罪となり、カード導線が v5 のクラッシュの残る候補になる。
- v13 はこの疑いを1つずつ潰すための1本。v13 が起動すればカード導線は無罪と確定し、P1 のストレージカード導線は完了になる。v13 が落ちれば候補(5)が原因と確定し、下記の代替案 B へ進む。

## 代替案 B（v13 が落ちた場合のみ。専用ラムダで迂回する）

Lambda49 の流用をやめ、タップ時に直接 `openDir(rootDir)` を呼ぶ専用リスナーにする。文字列の受け渡しと onTileClicked の switch  dispatch を経由しないため、流用まわりの疑いを切り離せる。

1. 新規ファイル `MainActivity$$ExternalSyntheticLambda201.smali`（Lambda200 を雛形にする。番号 201 は現行 decoded/ に存在しないことを確認済み）:

```smali
.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;->f$0:Ljp/melodyfiles/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;->f$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p1}, Ljp/melodyfiles/app/MainActivity;->lambda$buildHomePanel$201$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void
.end method
```

2. 新規合成メソッド（`.method synthetic lambda$buildHomePanel$4$...` の直前あたり。既存の合成メソッド群の末尾に置く）:

```smali
.method synthetic lambda$buildHomePanel$201$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void
.end method
```

3. 挿入する結線コード（アンカーは案 A と同じ 4576行目直後。v2 は Lambda201 のインスタンス用に使い、文字列は渡さない）:

```smali
    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;

    invoke-direct {v2, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
```

- rootDir が null の場合、openDir(null) がどう振る舞うかは未確認。タイル側の pswitch_9 も同じ呼び方（null チェックなし）のため、既存の挙動と同一。rootDir は起動時に決まるため通常は非 null。
- 案 B はタップ時のみ動作し、起動時には走らない。案 A と同じく起動時クラッシュの原因にはなりにくい。

## 再適用時の検証手順（v13 共通。案 A・案 B とも）

- ビルド後、成果物の再展開で挿入箇所が dex に入っていることを確認する（実行回 4〜9 と同じ手順）。
- v13 は候補(5)だけが入った状態にする。他の変更を積まない。
- 実機確認は 15:00〜15:10 の休憩時間帯に1本ずつ。結果が返るまで次を積まない。
- 候補(5)が完了すれば P1 は「ストレージカード導線」が復活し、P1 の残りはホーム画面タイルの見直し（タイル自体は既に3列グリッド＋色付き丸バッジで基盤は済み）だけになる。
