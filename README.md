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
- Two gallery layouts: the default grid, and a justified tile view that packs thumbnails edge-to-edge row by row while preserving their aspect ratios — thumbnail size is adjustable in both
- Thumbnail caching, saved in the browser so thumbnails show right away the next time (saved by hand per folder, or automatically when auto-save is enabled in Settings); video thumbnails automatically pick a representative frame, skipping dark or fade-in openings
- Video thumbnails play muted, at thumbnail size, while the pointer or keyboard focus rests on them — switchable in Settings, and off by default when the system asks for reduced motion
- Files whose extension doesn't match their content (e.g. a `.heic` file that is really a JPEG) are detected and handled by their real format
- Star files from the lightbox, and filter the gallery to starred files and/or by filename

### Lightbox

- Images and videos open "as large as possible" by default, with an actual-size (1:1) toggle and scrolling for media that doesn't fit
- Drag-to-select zoom, 90° rotation, checker background (for checking transparency and frame boundaries), video loop, and slideshow mode
- Image diff: open a parent folder containing two subfolders with matching filenames to compare both versions with a mouse-driven divider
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

The [tools/](tools/) folder has batch files for Windows, for tasks that are clearly faster and lighter with native [FFmpeg](https://ffmpeg.org/) than in the browser. To use them, install FFmpeg so that `ffmpeg` and `ffprobe` can be run from the command line.

- **convert-to-mp4.bat** — Converts every WMV and AVI file in the folder where you run it, and in its subfolders, to MP4. Each MP4 is saved next to the original, and files that already have an MP4 with the same name are skipped. The video is encoded on an NVIDIA graphics card (see the comments in the file for what to change without one). Long videos finish much faster this way than with HeV's in-browser conversion
- **rotate-video.bat** — Rotates a video clockwise by 90, 180, or 270 degrees and saves it next to the original (e.g. `rotate-video.bat video.mp4 180`; 90 degrees when the angle is omitted). Only the rotation information is rewritten, without re-encoding the video, so it finishes right away with no loss in quality. HeV's rotate-and-save is limited to what fits in the browser's memory, but this works on videos of several GB
- **remux-slow-mp4.bat** — Finds MP4 files that browsers are slow to open in the folder where you run it (or a folder dropped onto it) and its subfolders, and saves a remuxed copy of each next to the original as "-remux.mp4". Some MP4 files split their video data into thousands of small pieces, which makes HeV much slower to make their thumbnails and to start playing them, regardless of file size. Remuxing gathers the data into one piece without re-encoding, so it finishes in seconds with no loss in quality. Other MP4 files are skipped. Needs count-mdat.ps1 in the same folder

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

### [3.35.1] - 2026-11-29

#### Changed

- Deleting the saved thumbnails of the gallery shown is now the "Delete thumbnails of this gallery" button, next to "Delete saved thumbnails" under "Auto-save thumbnails" in the Settings tab. The result is shown below the buttons, and "Saved now" is updated. Previously, it was "Delete saved gallery thumbnails" under "All" in the convert menu at the top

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
- ギャラリーは通常のグリッド表示に加え、縦横比を保ったままサムネイルを行ごとに隙間なく敷き詰めるタイル表示に切り替え可能。サムネイルサイズはどちらの表示でも調整できる
- サムネイルのキャッシュ。ブラウザに保存し、次に開いたときもすぐに表示する（フォルダごとに手動で保存するか、設定で自動保存を有効にする）。動画のサムネイルは冒頭の暗転やフェードインを避けて代表フレームを自動選択
- 動画のサムネイルは、マウスカーソルまたはキーボードフォーカスがある間、サムネイルのサイズのまま無音で再生。設定で切り替え可能（OSのモーション低減設定が有効な場合は初期値OFF）
- 拡張子と中身が食い違うファイル（例：中身がJPEGの `.heic`）は、実際の形式を検出して扱う
- ライトボックスでファイルにスターを付け、ギャラリーをスター付きのファイルやファイル名で絞り込める

### ライトボックス

- 静止画・動画とも「できるだけ大きく」表示がデフォルト。原寸表示（1:1）への切り替えと、収まらない場合のスクロールに対応
- ドラッグで範囲選択するズーム、90度回転、市松模様背景（透過や画角の確認に）、動画のループ再生、スライドショーモード
- 画像Diff：同名ファイルを持つ2つのサブフォルダの親フォルダを開くと、マウス追従の境界線で両バージョンを重ねて比較できる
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

[tools/](tools/) フォルダに、Windows 用のバッチファイルを置いています。ブラウザで処理するより、ネイティブの [FFmpeg](https://ffmpeg.org/) で処理したほうが明らかに速く、軽く済む作業のためのものです。使うには、FFmpeg をインストールし、`ffmpeg` と `ffprobe` をコマンドラインから実行できるようにしておいてください。

- **convert-to-mp4.bat** — 実行したフォルダとそのサブフォルダにある WMV・AVI を、すべて MP4 に変換する。MP4 は元のファイルの隣に保存し、同じ名前の MP4 がすでにあるファイルは飛ばす。映像の変換には NVIDIA のグラフィックボードを使う（グラフィックボードがない場合の書き換え方は、ファイル内のコメントを参照）。長い動画は、HeV のブラウザ内での変換より、こちらのほうがずっと速く終わる
- **rotate-video.bat** — 動画を時計回りに 90・180・270 度回転して、元のファイルの隣に保存する（例：`rotate-video.bat video.mp4 180`。角度を省くと 90 度）。映像を作り直さず、回転の情報だけを書き換えるので、すぐに終わり、画質も落ちない。HeV の回転保存はブラウザのメモリに収まる大きさまでだが、こちらは数GBの動画でも回転できる
- **remux-slow-mp4.bat** — 実行したフォルダ（または bat にドロップしたフォルダ）とそのサブフォルダから、ブラウザで開くのが遅い MP4 を探し、詰め直したものを元のファイルの隣に「-remux.mp4」として保存する。MP4 の中には映像データを数千個に細かく分けて記録しているものがあり、ファイルサイズに関係なく、HeV でのサムネイルの作成や再生の開始がずっと遅くなる。詰め直しはデータを1つにまとめるだけで、映像を作り直さないので、数秒で終わり、画質も落ちない。それ以外の MP4 は飛ばす。同じフォルダに count-mdat.ps1 が必要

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

### [3.35.1] - 2026-11-29

#### 変更

- ギャラリーに表示中のファイルの保存済みサムネイルの削除を、設定タブの「サムネイルの自動保存」の「保存したサムネイルを削除」の隣の、「このギャラリーのサムネイルを削除」ボタンで行うように。結果はボタンの下に表示し、「現在の保存数」も更新する。これまでは、上部の変換メニューの「すべて」の「ギャラリーの保存済みサムネイルを削除」で行っていた

全履歴は [CHANGELOG.md](CHANGELOG.md) を参照。

