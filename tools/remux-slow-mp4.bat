@echo off
setlocal
rem Remux MP4 files that browsers are slow to open, in a folder and its subfolders.
rem Some MP4 files split their video data into thousands of small "mdat" boxes. Chrome (and so HeV)
rem takes much longer to make thumbnails of them and to start playing them.
rem Remuxing copies the video and audio into a new MP4 without re-encoding, so it is fast and lossless,
rem and the new file keeps all the data in one box.
rem Usage: open a terminal in the folder and run remux-slow-mp4.bat, or drop a folder onto this bat.
rem Output: "video-remux.mp4" next to each slow file. The originals are not changed;
rem         check the new file, then delete the original yourself if you like.
rem Files with 10 or more mdat boxes are remuxed (normal MP4 files have 1). Other files are skipped.
rem Files that already have a "-remux.mp4" next to them, and "-remux.mp4" files themselves, are skipped,
rem so it is safe to run again.
rem Needs count-mdat.ps1 in the same folder as this bat.

set "here=%~dp0"
set "dir=%~1"
if "%dir%"=="" set "dir=%cd%"
if not exist "%dir%\" (
  echo Folder not found: "%dir%"
  goto :end
)

rem File names can contain characters that cmd treats specially (& %% ! ^).
rem They are copied into variables here, while delayed expansion is off (so "!" stays as it is),
rem and :check reads them only with delayed expansion (!name!), which never re-parses the value.
rem Passing them as arguments to "call" would instead lose "%%" and run whatever follows "&".
for /r "%dir%" %%f in (*.mp4) do (
  set "file=%%f"
  set "base=%%~dpnf"
  set "name=%%~nf"
  set "nameext=%%~nxf"
  call :check
)
echo Done.

:end
pause
goto :eof

:check
setlocal EnableDelayedExpansion
if /i "!name:~-6!"=="-remux" goto :eof
if exist "!base!-remux.mp4" goto :done
rem Only the "MDAT=<number>" line counts; anything else (such as an error) leaves boxes empty
set "boxes="
for /f "tokens=1,2 delims==" %%a in ('powershell -NoProfile -ExecutionPolicy Bypass -File "!here!count-mdat.ps1" "!file!"') do (
  if "%%a"=="MDAT" set "boxes=%%b"
)
if not defined boxes goto :unknown
if !boxes! LSS 0 goto :unknown
if !boxes! LSS 10 goto :skip
echo Remux [!boxes! mdat boxes]: !file!
ffmpeg -hide_banner -loglevel error -stats -i "!file!" -map 0 -c copy -movflags +faststart "!base!-remux.mp4"
if errorlevel 1 goto :failed
goto :eof

:skip
echo Skip [!boxes! mdat]: !nameext!
goto :eof

:done
echo Skip [already remuxed]: !nameext!
goto :eof

:unknown
echo Skip [could not check]: !file!
echo   count-mdat.ps1: !here!count-mdat.ps1
goto :eof

:failed
rem Remove the unfinished file, so that the next run tries again
if exist "!base!-remux.mp4" del "!base!-remux.mp4"
echo Failed: !file!
goto :eof
