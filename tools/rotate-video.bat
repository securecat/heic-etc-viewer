@echo off
setlocal
rem Rotate a video clockwise by rewriting only its rotation metadata (no re-encoding, so it is fast and lossless).
rem Usage: rotate-video.bat "video.mp4" [90|180|270]   (clockwise, default 90)
rem        You can also drop a video file onto this bat (rotates 90 degrees clockwise).
rem Output: "video-rotated.mp4" next to the original. The original is not changed.
rem The rotation is added to the rotation the video already has (e.g. portrait iPhone videos).

if "%~1"=="" (
  echo Usage: rotate-video.bat "video.mp4" [90^|180^|270]
  goto :end
)
rem File paths in messages are quoted, so that a name with "&" is shown instead of being run as a command
if not exist "%~1" (
  echo File not found: "%~1"
  goto :end
)

set "deg=%~2"
if "%deg%"=="" set "deg=90"
if not "%deg%"=="90" if not "%deg%"=="180" if not "%deg%"=="270" (
  echo The angle must be 90, 180, or 270 [clockwise].
  goto :end
)

set "out=%~dpn1-rotated%~x1"
if exist "%out%" (
  echo Already exists: "%out%"
  goto :end
)

rem Current rotation, as ffprobe reports it (counterclockwise degrees; empty when the video has none)
set "cur=0"
for /f "delims=" %%r in ('ffprobe -v error -select_streams v:0 -show_entries stream_side_data^=rotation -of default^=noprint_wrappers^=1:nokey^=1 "%~1"') do set "cur=%%r"

rem -display_rotation also takes counterclockwise degrees, so a clockwise turn is subtracted
set /a "rot=(cur - deg) %% 360"

ffmpeg -hide_banner -display_rotation %rot% -i "%~1" -c copy -movflags +faststart "%out%"

:end
pause
