# HEIC etc Viewer

A single-file local image/video viewer and converter with HEIC, PDF, and ICO support — built for browsing and converting iPhone photo exports.

## Overview

**HEIC etc Viewer** is a single HTML file that runs entirely in your browser. No data is sent to any server — all file processing happens locally between your browser and your local storage. This means it works equally well whether hosted on the web or run locally. The UI is available in English and Japanese.

### Supported formats

- Images: HEIC/HEIF, JPEG, JFIF, PNG, WebP, GIF, AVIF, SVG, BMP, TIFF, ICO
- Videos: MP4, WebM, MOV, M4V, WMV, AVI, MKV
- Documents: PDF

### Folders & gallery

- WAI-ARIA APG-compliant folder tree (fully keyboard operable) and folder drag & drop
- Three gallery layouts: the default grid, a justified tile view that packs thumbnails edge-to-edge row by row while preserving their aspect ratios, and a file name list with small thumbnails — thumbnail size (text size in the list) is adjustable in all of them
- Thumbnail caching, saved in the browser so thumbnails show right away the next time (saved by hand per folder, or automatically when auto-save is enabled in Settings); video thumbnails automatically pick a representative frame, skipping dark or fade-in openings
- Video thumbnails play muted, at thumbnail size, while the pointer or keyboard focus rests on them — switchable in Settings, and off by default when the system asks for reduced motion
- Files whose extension doesn't match their content (e.g. a `.heic` file that is really a JPEG) are detected and handled by their real format
- Star files from the lightbox, and filter the gallery to starred files and/or by filename

### Lightbox

- Images and videos open "as large as possible" by default, with an actual-size (1:1) toggle and scrolling for media that doesn't fit
- Drag-to-select zoom (saving while zoomed saves only the zoomed area, so it also works for cropping), 90° rotation, checker background (for checking transparency and frame boundaries), video loop, and slideshow mode
- Image diff: open a parent folder containing two subfolders with matching filenames to compare both versions with a mouse-driven divider
- File info: dimensions, file size, last-modified time, and EXIF data (date taken, camera, lens, exposure settings, location), copyable as JSON
- WMV, AVI, and MKV are converted to MP4 in your browser and then played — WMV and AVI on a button press, MKV automatically in the background when opened
- Keyboard shortcuts for all major operations

### Conversion

- Images → WebP, PNG, JPEG (normal or high compression), or PDF — one file at a time, or in bulk as a zip. Lossy conversions can be previewed against the original before downloading
- Videos → audio track extraction (without re-encoding where possible) and thumbnail image export
- PDFs → split into one PDF per page

### AI alt text

- Alt text generation for images using Chrome's built-in on-device AI (Prompt API / Gemini Nano) — per image in the lightbox, or in bulk as a JSON file. Nothing is sent off your device

## Tech Stack

Built as a single HTML file with no build tools or package dependencies.

- **Vanilla HTML** / **CSS** / **JavaScript** — no frameworks
- **[libheif.js](https://github.com/strukturag/libheif)** — HEIC/HEIF decoding via WebAssembly, run in a Web Worker (loaded from CDN)
- **[UTIF.js](https://github.com/photopea/UTIF.js)** — TIFF decoding, run in a Web Worker (loaded from CDN)
- **[ffmpeg.wasm](https://github.com/ffmpegwasm/ffmpeg.wasm)** — MP4 conversion for WMV/AVI playback, and their thumbnails (loaded from CDN)
- **[PDF.js](https://github.com/mozilla/pdf.js)** — PDF thumbnail rendering (loaded from CDN)
- **[jsPDF](https://github.com/parallax/jsPDF)** — PDF generation for the convert-to-PDF feature (loaded from CDN)
- **[pdf-lib](https://github.com/Hopding/pdf-lib)** — per-page PDF splitting (loaded from CDN)
- **[mediabunny](https://github.com/Vanilagy/mediabunny)** — MKV-to-MP4 playback conversion and audio track extraction from videos (loaded from CDN)
- **[client-zip](https://github.com/Touffy/client-zip)** — zip generation for bulk downloads (loaded from CDN)
- **Prompt API (Gemini Nano)** — Chrome's built-in on-device AI, used for alt text generation
- **Canvas API** — video frame thumbnails, zoom region rendering, and image re-encoding for conversion
- **File System API** (`webkitdirectory`, `DataTransferItem.webkitGetAsEntry`) — local folder access and directory tree traversal

## HeV Sender (companion Chrome extension)

**HeV Sender** is a Chrome extension that collects images, videos, and PDFs from the page you are viewing and sends them to HEIC etc Viewer. See [its own README](chrome-extension/README.md) for details.

## Command-line tools

The [tools/](tools/) folder has batch files for Windows, for tasks that are clearly faster and lighter with native [FFmpeg](https://ffmpeg.org/) than in the browser, such as converting long videos and rotating large ones. See [its own README](tools/README.md) for details.

## Installation

The easiest way is to open the hosted version on GitHub Pages:

**https://securecat.github.io/heic-etc-viewer/**

> Your files never leave your device. 

Alternatively, download heic-etc-viewer.html and open it directly in Chrome.

### Note for local use

Opening via `file://` disables folder drag & drop due to browser security restrictions. To enable it, run a local server in the same folder:

```
npx serve .
# or
python -m http.server 8080
```

Then open `http://localhost:3000/heic-etc-viewer.html` in Chrome.

## Changelog

### [3.38.0] - 2026-12-20

#### Added

- A file name list view in the gallery. The layout button in the header now switches between the default view, the tile view, and the file name list in turn. The list shows one file per row, with a thumbnail the size of the text in front of the file name; a file name too long for the gallery width is cut off with an ellipsis. Clicking a file opens it in the lightbox, as in the other views. The thumbnail size slider changes the text size (12px to 20px, 16px in the middle). Videos do not play on hover in this view. A thumbnail that is still loading shows a spinner, and one that failed to load or cannot be played shows a red ×

#### Changed

- The star button in the lightbox now turns the same gray as the other buttons on hover. Previously, the change was faint

#### Fixed

- When some images failed to load in the gallery, the message was in English even when the UI was in Japanese

See [CHANGELOG.md](CHANGELOG.md) for full history.

---

# HEIC etc Viewer（HEICなどビューアー）

HEIC、PDF、ICOに対応した、単一ファイルで動作するローカル画像・動画ビューアー＆コンバーター。iPhoneから書き出した写真の閲覧・変換に最適化されています。

## 概要

「HEIC etc Viewer」は、ブラウザ上で完全に動作する単一のHTMLファイルです。データがサーバーに送信されることはなく、すべてのファイル処理はブラウザとローカルストレージの間で完結します。そのため、Web上でホストする場合でもローカルで実行する場合でも、同様に利用可能です。UIは英語・日本語に対応しています。

### 対応形式

- 画像：HEIC/HEIF、JPEG、JFIF、PNG、WebP、GIF、AVIF、SVG、BMP、TIFF、ICO
- 動画：MP4、WebM、MOV、M4V、WMV、AVI、MKV
- ドキュメント：PDF

### フォルダとギャラリー

- WAI-ARIA APG準拠のフォルダツリー（キーボード操作に完全対応）と、フォルダのドラッグ＆ドロップ
- ギャラリーは通常のグリッド表示に加え、縦横比を保ったままサムネイルを行ごとに隙間なく敷き詰めるタイル表示と、小さなサムネイル付きのファイル名一覧に切り替え可能。サムネイルサイズ（ファイル名一覧では文字の大きさ）はどの表示でも調整できる
- サムネイルのキャッシュ。ブラウザに保存し、次に開いたときもすぐに表示する（フォルダごとに手動で保存するか、設定で自動保存を有効にする）。動画のサムネイルは冒頭の暗転やフェードインを避けて代表フレームを自動選択
- 動画のサムネイルは、マウスカーソルまたはキーボードフォーカスがある間、サムネイルのサイズのまま無音で再生。設定で切り替え可能（OSのモーション低減設定が有効な場合は初期値OFF）
- 拡張子と中身が食い違うファイル（例：中身がJPEGの `.heic`）は、実際の形式を検出して扱う
- ライトボックスでファイルにスターを付け、ギャラリーをスター付きのファイルやファイル名で絞り込める

### ライトボックス

- 静止画・動画とも「できるだけ大きく」表示がデフォルト。原寸表示（1:1）への切り替えと、収まらない場合のスクロールに対応
- ドラッグで範囲選択するズーム（ズーム中に保存すると、ズームした範囲だけを保存するので、トリミングにも使える）、90度回転、市松模様背景（透過や画角の確認に）、動画のループ再生、スライドショーモード
- 画像Diff：同名ファイルを持つ2つのサブフォルダの親フォルダを開くと、マウス追従の境界線で両バージョンを重ねて比較できる
- ファイル情報：画角・ファイルサイズ・更新日時と、EXIF（撮影日時・機種・レンズ・露出の設定・位置情報）を表示。JSON形式でコピーできる
- WMV・AVI・MKVはブラウザ内でMP4に変換して再生（WMV・AVIはボタン操作で、MKVは開くと自動でバックグラウンド変換）
- 主要な操作はキーボードショートカットに対応

### 変換

- 画像 → WebP・PNG・JPEG（通常・高圧縮）・PDF。1ファイルずつでも、まとめてzipでも保存可能。非可逆形式は変換前に元画像と重ねてプレビュー比較できる
- 動画 → 音声トラックの抽出（可能な限り再エンコードなし）、サムネイル画像の書き出し
- PDF → 1ページずつのPDFに分割

### AIによる代替テキスト生成

- Chrome内蔵のオンデバイスAI（Prompt API / Gemini Nano）で画像の代替テキストを生成。ライトボックスで1枚ずつ、または一括でJSONファイルに書き出し。データが端末の外に送信されることはない

## 技術スタック

ビルドツールやパッケージの依存関係を使用せず、単一のHTMLファイルとして構築されています。

- **Vanilla HTML** / **CSS** / **JavaScript** — フレームワーク不使用
- **[libheif.js](https://github.com/strukturag/libheif)** — WebAssemblyによるHEIC/HEIFデコード。Web Worker上で実行（CDNから読み込み）
- **[UTIF.js](https://github.com/photopea/UTIF.js)** — TIFFデコード。Web Worker上で実行（CDNから読み込み）
- **[ffmpeg.wasm](https://github.com/ffmpegwasm/ffmpeg.wasm)** — WMV/AVI再生のためのMP4変換とサムネ表示（CDNから読み込み）
- **[PDF.js](https://github.com/mozilla/pdf.js)** — PDFサムネイルのレンダリング（CDNから読み込み）
- **[jsPDF](https://github.com/parallax/jsPDF)** — PDF変換保存機能のPDF生成（CDNから読み込み）
- **[pdf-lib](https://github.com/Hopding/pdf-lib)** — PDFのページごと分割（CDNから読み込み）
- **[mediabunny](https://github.com/Vanilagy/mediabunny)** — MKVの再生用MP4変換、動画からの音声トラック抽出（CDNから読み込み）
- **[client-zip](https://github.com/Touffy/client-zip)** — 一括ダウンロード時のzip生成（CDNから読み込み）
- **Prompt API（Gemini Nano）** — 代替テキスト生成に使うChrome内蔵のオンデバイスAI
- **Canvas API** — 動画フレームのサムネイル生成・ズーム領域のレンダリング・変換機能での画像再エンコード
- **File System API** (`webkitdirectory`, `DataTransferItem.webkitGetAsEntry`) — ローカルフォルダへのアクセスおよびディレクトリツリーの走査

## HeV Sender（連携Chrome拡張）

**HeV Sender** は、表示中のページの画像・動画・PDFを収集して HEIC etc Viewer へ送出するChrome拡張です。詳細は[拡張側のREADME](chrome-extension/README.md)を参照してください。

## コマンドラインツール

[tools/](tools/) フォルダに、Windows 用のバッチファイルを置いています。長い動画の変換や大きな動画の回転など、ブラウザで処理するより、ネイティブの [FFmpeg](https://ffmpeg.org/) で処理したほうが明らかに速く、軽く済む作業のためのものです。詳細は[ツール側のREADME](tools/README.md)を参照してください。

## インストール

最も簡単な方法は、GitHub Pagesでホストされているバージョンを開くことです：

**https://securecat.github.io/heic-etc-viewer/**

> サーバーへデータが送信されることはありません。ファイルの処理はすべて、ブラウザとローカルストレージの間でローカルに行われます。

あるいは、`heic-etc-viewer.html` をダウンロードし、Chrome で直接開いてください。

### ローカル環境で使用する際の注意点

`file://` 経由で開くと、ブラウザのセキュリティ制限により、フォルダのドラッグ＆ドロップが無効になります。これを有効にするには、同じフォルダ内でローカルサーバーを起動してください：

```
npx serve .
# または
python -m http.server 8080
```

ローカルサーバー起動後、Chromeで `http://localhost:3000/heic-etc-viewer.html` を開きます。

## 更新履歴

### [3.38.0] - 2026-12-20

#### 追加

- ギャラリーに、ファイル名一覧の表示。ヘッダーのレイアウト切り替えボタンで、通常表示・タイル表示・ファイル名一覧の順に切り替わる。ファイル名一覧は1行に1ファイルで、ファイル名の前に文字と同じ大きさのサムネイルを添える。ギャラリーの幅に収まらないファイル名は、末尾を「…」で省略する。ファイルをクリックするとライトボックスで開くのは、ほかの表示と同じ。サムネイルサイズのスライダーで、文字の大きさが変わる（12px〜20px、中央が16px）。この表示では、動画のホバー再生はしない。読み込み中のサムネイルにはスピナーを、読み込みに失敗したものや再生できないものには赤い×を出す

#### 変更

- ライトボックスのスターのボタンにマウスを乗せた時、ほかのボタンと同じ灰色になるようにした。これまでは、色の変化が小さかった

#### 修正

- ギャラリーで一部の画像の読み込みに失敗した時、日本語表示でもメッセージが英語になっていた

全履歴は [CHANGELOG.md](CHANGELOG.md) を参照。

