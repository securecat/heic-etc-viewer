@echo off
setlocal
rem Make quiet voices in videos easier to hear, by raising the volume where it is low.
rem The volume is measured every few seconds, and quiet stretches are raised while loud ones are left
rem about as they are. So when someone speaks much more quietly than the others, their parts get louder.
rem Only the audio is processed; the video is copied as it is (no re-encoding), so it is fast and lossless.
rem Usage: boost-quiet-voices.bat "video.mp4"   process one video (you can also drop a video onto this bat)
rem        boost-quiet-voices.bat "folder"      process the videos in a folder and its subfolders
rem        boost-quiet-voices.bat               process the videos in the current folder and its subfolders
rem Target files: MP4, M4V, MOV, and MKV.
rem Output: "video-level.mp4" (same type as the original) next to each original. The originals are not changed.
rem Files that already have a "-level" file next to them, and "-level" files themselves, are skipped,
rem so it is safe to run again.
rem
rem Settings (in the "af" line below):
rem   dynaudnorm       raise quiet stretches and leave loud ones as they are
rem   f=250            the length of each measured stretch, in milliseconds
rem   g=15             how many stretches are smoothed together (odd number). Lower it (e.g. 7)
rem                    to react faster when the speaker changes
rem   m=20             raise the volume by up to 20 times. Lower it (e.g. 10) if background noise
rem                    in silent parts becomes too loud
rem   -c:a aac -b:a 160k   encode the audio as AAC at 160 kbps
set "af=dynaudnorm=f=250:g=15:m=20"

set "target=%~1"
if "%target%"=="" set "target=%cd%"
if exist "%target%\" goto :folder
if exist "%target%" goto :single
echo Not found: "%target%"
goto :end

:single
set "single=1"
set "file=%~f1"
set "base=%~dpn1"
set "name=%~n1"
set "nameext=%~nx1"
set "ext=%~x1"
call :one
goto :end

:folder
rem File names can contain characters that cmd treats specially (& %% ! ^).
rem They are copied into variables here, while delayed expansion is off (so "!" stays as it is),
rem and :one reads them only with delayed expansion (!file!), which never re-parses the value.
for /r "%target%" %%f in (*.mp4 *.m4v *.mov *.mkv) do (
  set "file=%%f"
  set "base=%%~dpnf"
  set "name=%%~nf"
  set "nameext=%%~nxf"
  set "ext=%%~xf"
  call :one
)
echo Done.

:end
pause
goto :eof

:one
setlocal EnableDelayedExpansion
if /i "!name:~-6!"=="-level" goto :output
set "out=!base!-level!ext!"
if exist "!out!" goto :done
rem Videos without audio have nothing to level
set "audio="
for /f "delims=" %%a in ('ffprobe -v error -select_streams a -show_entries stream^=index -of csv^=p^=0 "!file!"') do set "audio=%%a"
if not defined audio goto :noaudio
rem -movflags is an MP4/MOV option; MKV does not take it
set "mov="
if /i not "!ext!"==".mkv" set "mov=-movflags +faststart"
echo Level: !file!
rem All video, audio and subtitle tracks are kept; every audio track is leveled
ffmpeg -hide_banner -loglevel error -stats -i "!file!" -map 0:v? -map 0:a? -map 0:s? -c copy -af "!af!" -c:a aac -b:a 160k !mov! "!out!"
if errorlevel 1 goto :failed
goto :eof

:output
rem Said only for a single file; in a folder, every "-level" file would be listed again
if defined single echo Skip [output of this bat]: !nameext!
goto :eof

:done
echo Skip [already leveled]: !nameext!
goto :eof

:noaudio
echo Skip [no audio]: !nameext!
goto :eof

:failed
rem Remove the unfinished file, so that the next run tries again
if exist "!out!" del "!out!"
echo Failed: !file!
goto :eof
