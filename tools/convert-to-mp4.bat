@echo off
rem Convert every WMV and AVI file in the current folder and its subfolders to MP4.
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

for /r %%f in (*.wmv *.avi) do (
  if not exist "%%~dpnf.mp4" (
    ffmpeg -hide_banner -i "%%f" -c:v h264_nvenc -cq 23 -c:a aac -b:a 160k -movflags +faststart "%%~dpnf.mp4"
  )
)
pause
