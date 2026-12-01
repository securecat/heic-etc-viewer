# Command-line tools

Batch files for Windows that go with [HEIC etc Viewer](../README.md), for tasks that are clearly faster and lighter with native [FFmpeg](https://ffmpeg.org/) than in the browser.

## Requirements

Install FFmpeg so that `ffmpeg` and `ffprobe` can be run from the command line. Adding this folder to `PATH` lets you run the batch files from any folder.

## Tools

- **convert-to-mp4.bat** — Converts every WMV and AVI file in the folder where you run it, and in its subfolders, to MP4. MKV files are converted too, but only those whose video browsers cannot decode, such as MPEG-2 from DVDs; HeV plays the other MKV files itself, so they are skipped. Interlaced MKV video is also deinterlaced, and MKV subtitles are left out. Each MP4 is saved next to the original, and files that already have an MP4 with the same name are skipped. The video is encoded on an NVIDIA graphics card (see the comments in the file for what to change without one). Long videos finish much faster this way than with HeV's in-browser conversion
- **rotate-video.bat** — Rotates a video clockwise by 90, 180, or 270 degrees and saves it next to the original (e.g. `rotate-video.bat video.mp4 180`; 90 degrees when the angle is omitted). Only the rotation information is rewritten, without re-encoding the video, so it finishes right away with no loss in quality. HeV's rotate-and-save is limited to what fits in the browser's memory, but this works on videos of several GB
- **remux-slow-mp4.bat** — Finds MP4 files that browsers are slow to open in the folder where you run it (or a folder dropped onto it) and its subfolders, and saves a remuxed copy of each next to the original as "-remux.mp4". Some MP4 files split their video data into thousands of small pieces, which makes HeV much slower to make their thumbnails and to start playing them, regardless of file size. Remuxing gathers the data into one piece without re-encoding, so it finishes in seconds with no loss in quality. Other MP4 files are skipped. Needs count-mdat.ps1 in the same folder
- **boost-quiet-voices.bat** — Makes quiet voices easier to hear, for videos where some people speak much more quietly than others. The volume is measured every few seconds, and quiet stretches are raised while loud ones are left about as they are. Pass a video (`boost-quiet-voices.bat video.mp4`, or drop it onto the bat) to process just that one, or run it without one to process the MP4, M4V, MOV, and MKV files in the folder where you run it and its subfolders (a folder can also be passed or dropped). The result is saved next to the original as "-level" (e.g. `video-level.mp4`). Only the audio is processed and the video is copied as it is, so it finishes quickly with no loss in picture quality. Videos without audio, and videos already processed, are skipped

---

# コマンドラインツール

[HEIC etc Viewer](../README.md) と組み合わせて使う、Windows 用のバッチファイルです。ブラウザで処理するより、ネイティブの [FFmpeg](https://ffmpeg.org/) で処理したほうが明らかに速く、軽く済む作業のためのものです。

## 必要なもの

FFmpeg をインストールし、`ffmpeg` と `ffprobe` をコマンドラインから実行できるようにしておいてください。このフォルダを `PATH` に追加しておくと、どのフォルダからでもバッチファイルを実行できます。

## ツール

- **convert-to-mp4.bat** — 実行したフォルダとそのサブフォルダにある WMV・AVI を、すべて MP4 に変換する。MKV も変換するが、対象は DVD の MPEG-2 など、映像をブラウザでデコードできないものだけ。それ以外の MKV は HeV で再生できるので飛ばす。MKV のインターレースの映像は縞模様も取り除き、字幕は入れない。MP4 は元のファイルの隣に保存し、同じ名前の MP4 がすでにあるファイルは飛ばす。映像の変換には NVIDIA のグラフィックボードを使う（グラフィックボードがない場合の書き換え方は、ファイル内のコメントを参照）。長い動画は、HeV のブラウザ内での変換より、こちらのほうがずっと速く終わる
- **rotate-video.bat** — 動画を時計回りに 90・180・270 度回転して、元のファイルの隣に保存する（例：`rotate-video.bat video.mp4 180`。角度を省くと 90 度）。映像を作り直さず、回転の情報だけを書き換えるので、すぐに終わり、画質も落ちない。HeV の回転保存はブラウザのメモリに収まる大きさまでだが、こちらは数GBの動画でも回転できる
- **remux-slow-mp4.bat** — 実行したフォルダ（または bat にドロップしたフォルダ）とそのサブフォルダから、ブラウザで開くのが遅い MP4 を探し、詰め直したものを元のファイルの隣に「-remux.mp4」として保存する。MP4 の中には映像データを数千個に細かく分けて記録しているものがあり、ファイルサイズに関係なく、HeV でのサムネイルの作成や再生の開始がずっと遅くなる。詰め直しはデータを1つにまとめるだけで、映像を作り直さないので、数秒で終わり、画質も落ちない。それ以外の MP4 は飛ばす。同じフォルダに count-mdat.ps1 が必要
- **boost-quiet-voices.bat** — 声の小さい人と大きい人が混ざった動画で、小さい声を聞き取りやすくする。数秒ごとに音量を測り、小さい区間は大きく、大きい区間はほぼそのままにする。動画を指定すると（`boost-quiet-voices.bat video.mp4`、または bat にドロップ）その1本だけを、指定しないと実行したフォルダとそのサブフォルダの MP4・M4V・MOV・MKV を処理する（フォルダの指定・ドロップも可）。結果は元のファイルの隣に「-level」を付けて保存する（例：`video-level.mp4`）。処理するのは音声だけで、映像はそのままコピーするので、すぐに終わり、画質も落ちない。音声のない動画と、処理済みの動画は飛ばす
