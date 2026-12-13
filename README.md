# MelodyFiles 完成度向上プロジェクト

MelodyFiles（jp.melodyfiles.app 3.2、USB対応版）の完成度向上プロジェクト。
ファイルマネージャー+ の操作感とUIを目標に、smaliとリソースを改変している。

## 概要

- ホーム画面のカテゴリタイル、サイドパネル、検索、履歴、ストレージ分析などの表示と操作の改善
- 音楽再生まわり（DAP画面、通知、プレイリスト、お気に入り）の改善
- 拡張機能（プラグイン）の追加と管理
- SDカード・USBストレージの認識と表示の改善
- 各バージョンの変更内容は [CHANGELOG.md](CHANGELOG.md)、詳細記録は [VERSIONS.md](VERSIONS.md) にある

## 入手方法

各バージョンのAPKは [Releases](https://github.com/junkdaisuki/melodyfiles-polish/releases) から入手できる。
全バージョンをまとめたアーカイブReleaseもある。署名は全版共通で、そのまま上書きインストールできる。

既存のファイル・ディレクトリはすべて元のパスに配置したまま使う。移動・削除・読み取り専用化はしない。
アーカイブ・補助資産も必要時に読み書き・操作してよい。運用ルールは [PLAN.md](PLAN.md) を参照。

## リポジトリ構成

### 稼働中コア領域（Active Core）

- [decoded/](decoded/): apktool 展開済みの改変対象。ビルドの正本。smali とリソースをここで編集する
- [plugins-src/](plugins-src/): 拡張機能プラグインのソース（sample、mangapdf）。切り出し可能な機能はここへの分離を優先する
- [icon-design/](icon-design/): アプリアイコンの原画と生成スクリプト。アイコン差し替え時に読み書きする

### 基幹管理ドキュメント（Core Docs）

- [README.md](README.md): 本ファイル。リポジトリ構成の案内
- [PLAN.md](PLAN.md): 全体計画 (P0〜P8) と運用ルール。通常作業の計画正本
- [AUDIT.md](AUDIT.md): 初期監査と、機密・権利に関する監査記録
- [CHANGELOG.md](CHANGELOG.md): 変更内容の一覧 (新機能・修正・バージョン、新しい順)
- [VERSIONS.md](VERSIONS.md): バージョン別記録 (バージョン・差分・ビルド情報・実機確認)。バージョンが変わるたびに追記する
- [WORKLOG.md](WORKLOG.md): 実行記録 (全256回予定)。各回の変更・検証・GitHub送信を記録する

### アーカイブ・補助資産（Archive & Auxiliary — ルート配置維持・必要時操作可）

いずれもルート直下のまま置く。スクリプトやツールの出力先、指定タスクでの再適用・追記、比較・退避など、必要時には読み書きしてよい。

- [backup-v7/](backup-v7/): v7 時点の MainActivity 系 smali 3件の退避。切り分け・比較・差し戻しの基準として参照する。更新する場合は直前の状態を保全してから行い、WORKLOG.md に記録する
- [decompile.log](decompile.log): 初期展開時の apktool ログ。再展開時に出力先として上書きされ得る
- [p4-topbar-plan.md](p4-topbar-plan.md): P4 上部バー目標形の実装準備メモ（実行18）。当時の調査記録で、現行計画ではない
- [p5-performance-plan.md](p5-performance-plan.md): P5 性能の静的監査メモ（実行19）。当時の候補洗い出しで、現行計画ではない
- [reapply-candidate2.md](reapply-candidate2.md): 切り分け再適用 候補(2)「タイトル/パス表示」の準備メモ。再適用・進捗追記の対象になり得る
- [reapply-candidate3.md](reapply-candidate3.md): 切り分け再適用 候補(3)「段数削減」＋候補(4)「戻る遷移」の準備メモ。同上
- [reapply-candidate5.md](reapply-candidate5.md): 切り分け再適用 候補(5)「ストレージカード導線」の準備メモ。同上

## リポジトリに含まれないもの

- out/: 成果物APKの置き場（バイナリのためこのリポジトリには含まれない）
- 署名鍵（keystore 等）: 含まれない。パスは PLAN.md に記載のみ
