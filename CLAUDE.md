## リポジトリ構成

- `heic-etc-viewer.html` — viewer本体（単一HTMLアプリ）
- `chrome-extension/` — 連携Chrome拡張「HeV Sender」。viewer本体とは**別バージョン**で管理する

## UIの変更

- UI（viewer本体・Chrome拡張とも）を変えるときは、先に `docs/ACCESSIBILITY.md` の「貢献者への期待」を読み、それに従うこと
- `heic-etc-viewer.html` の動作を変えたら、コミットする前に `verify` スキルで確認すること（`main` にpushすると、そのまま公開されるため）

## バージョン管理

- 更新のたびに semver に従ってバージョンを上げること
- バージョン番号を更新する箇所（3箇所）：
  - `heic-etc-viewer.html` のヘッダー内バージョン表記（`.app-title` スパン末尾の `v?.?.?` テキスト）
  - `CHANGELOG.md`（バージョン見出し）
  - `README.md`（バージョン見出し）
- 変更内容は以下の2箇所に記載すること：

### CHANGELOG.md（全履歴）

- [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) 形式に従うこと（ただし `[Unreleased]` セクションは使わない）
- 英語セクション → `---` → 日本語セクションの構成
- バージョン見出し形式：`## [1.2.0] - 2026-05-28`
- 変更は `###` 見出しでカテゴリ別に記載すること
  - 英語セクション：`Added` / `Changed` / `Deprecated` / `Removed` / `Fixed` / `Security`
  - 日本語セクション：`追加` / `変更` / `非推奨` / `削除` / `修正` / `セキュリティ`

### README.md（最新バージョンのみ）

- Changelog セクション（日本語は 更新履歴 セクション）に**最新バージョンのみ**記載すること
- 英語セクション → `---` → 日本語セクションの構成（CHANGELOG.md と同様）
- 形式：
```
### [2.1.0] - 2026-06-28

#### Added

- content

---

### [2.1.0] - 2026-06-28

#### 追加

- 内容
```
- 古いバージョンの記載は不要（CHANGELOG.md へのリンクで補完済み）

## Chrome拡張「HeV Sender」のバージョン管理

- バージョン記載箇所：`chrome-extension/manifest.json` の `version`
- 変更内容は `chrome-extension/CHANGELOG.md`（全履歴）と `chrome-extension/README.md`（最新バージョンのみ）に記載すること
- フォーマットは viewer 本体に合わせること（同一リポジトリのため）。CHANGELOG.md は `## [1.2.0] - YYYY-MM-DD`、README.md は `### [1.2.0] - YYYY-MM-DD` 形式で、変更は `###`（README は `####`）見出しでカテゴリ別に記載
- いずれも英語セクション → `---` → 日本語セクションの構成（本体と同様）
- viewer本体とのプロトコル（postMessage の `hev-ready` / `hev-files` / `hev-received`）や対応拡張子リスト（`KNOWN_EXTS`）を変える場合は、両側の整合を必ず確認すること

## Markuplint

- `heic-etc-viewer.html` 内の `libheif-bundle.js` の `<script src="...">` に対する「`defer` 属性が必要」というエラーは、リポジトリ直下の `.markuplintrc` で対象スクリプトのみ抑制済み（他のチェックはすべて有効）。手動で無視する必要はない
  - プログラムの都合上、`defer` を付けると読み込み順序が崩れて動作しなくなるため
  - `.markuplintrc` を編集する際は、必ず `"extends": ["markuplint:recommended"]` を残すこと。設定ファイルが1つでも存在すると markuplint既定の recommended プリセットの自動適用が効かなくなるため、これを外すと defer 以外の全チェックまで無効化されてしまう

