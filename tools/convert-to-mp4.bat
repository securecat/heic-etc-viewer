@echo off
setlocal
rem Convert every WMV and AVI file in the current folder and its subfolders to MP4.
rem MKV files are converted too, but only those whose video browsers cannot decode
rem (such as MPEG-2 from DVDs). HeV plays the others itself, so they are skipped.
rem Usage: open a terminal in the folder to convert, and run convert-to-mp4.bat.
rem Output: "video.mp4" next to each original. The originals are not changed or deleted.
rem Files that already have an MP4 with the same name are skipped, so it is safe to run again.
rem
rem Settings:
rem   -c:v h264_nvenc       encode the video as H.264 on an NVIDIA GPU (fast).
rem                         Without an NVIDIA GPU, use "-c:v libx264 -crf 23" instead (CPU, slower).
rem   -cq 23                video quality: lower is better quality and bigger files.
rem   -c:a aac -b:a 160k    encode the audio as AAC at 160 kbps.
rem   -movflags +faststart  put the index at the start of the file, so playback can begin before it fully loads.
rem   MKV only:
rem   -vf yadif=deint=interlaced  remove the stripes of interlaced video (DVDs, TV recordings).
rem                               Frames that are not interlaced are left as they are.
rem   -sn                         leave out subtitles (MP4 cannot hold most MKV subtitle formats).

rem File names can contain characters that cmd treats specially (& %% ! ^).
rem They are copied into variables here, while delayed expansion is off (so "!" stays as it is),
rem and :one reads them only with delayed expansion (!file!), which never re-parses the value.
for /r %%f in (*.wmv *.avi *.mkv) do (
  set "file=%%f"
  set "base=%%~dpnf"
  set "ext=%%~xf"
  call :one
)
pause
goto :eof

:one
setlocal EnableDelayedExpansion
if exist "!base!.mp4" goto :eof
if /i "!ext!"==".mkv" goto :mkv
ffmpeg -hide_banner -i "!file!" -c:v h264_nvenc -cq 23 -c:a aac -b:a 160k -movflags +faststart "!base!.mp4"
goto :eof

:mkv
rem The codec of the first video track, as ffprobe reports it (e.g. h264, mpeg2video)
set "codec="
for /f "delims=" %%c in ('ffprobe -v error -select_streams v:0 -show_entries stream^=codec_name -of default^=noprint_wrappers^=1:nokey^=1 "!file!"') do set "codec=%%c"
if not defined codec goto :unknown
rem Video that HeV can play itself (it converts the MKV in the browser, usually in a moment)
for %%k in (h264 hevc vp8 vp9 av1) do if /i "!codec!"=="%%k" goto :playable
echo Convert [!codec!]: !file!
ffmpeg -hide_banner -i "!file!" -vf yadif=deint=interlaced -c:v h264_nvenc -cq 23 -c:a aac -b:a 160k -sn -movflags +faststart "!base!.mp4"
goto :eof

:playable
echo Skip [!codec!, HeV can play it]: !file!
goto :eof

:unknown
echo Skip [could not check]: !file!
goto :eof
