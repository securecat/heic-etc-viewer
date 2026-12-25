@echo off
setlocal
rem Crop images to the same area, with ImageMagick.
rem To choose the area by eye for one image, use HeV instead: zoom into the area in the lightbox,
rem then save it with "Convert to..." (only the zoomed area is saved).
rem Usage: crop-image.bat "photo.jpg" 1920x1080+0+120      crop one image
rem        crop-image.bat "folder" 1920x1080+0+120         crop the images in a folder and its subfolders
rem        crop-image.bat "folder" 1080x1080 center        crop around a position instead of from the top left
rem        crop-image.bat 1920x1080+0+120                  crop the images in the current folder and its subfolders
rem        You can also drop an image or a folder onto this bat; it then asks for the area.
rem Area: WIDTHxHEIGHT+LEFT+TOP in pixels, as ImageMagick writes it. "1920x1080+0+120" keeps a 1920x1080 area
rem       whose top left corner is 120 px down from the top left corner of the image.
rem       Sizes can also be percentages ("50%x50%"). Without +LEFT+TOP, the area starts at the top left corner.
rem Position (optional): where the area is placed, and what +LEFT+TOP counts from:
rem       center, north (top), south (bottom), east (right), west (left), northeast, northwest, southeast, southwest
rem Target files: JPEG, PNG, WebP, GIF, TIFF, BMP, AVIF, HEIC, and HEIF.
rem Output: "photo-crop.jpg" (same type as the original; HEIC and HEIF are saved as JPEG) next to each original.
rem The originals are not changed. Files that already have a "-crop" file next to them, and "-crop" files
rem themselves, are skipped, so it is safe to run again (delete the "-crop" files to crop them again with another area).
rem The rotation of photos taken in portrait orientation is applied before cropping, so the area is counted
rem on the image as it is shown.

where magick >nul 2>nul
if errorlevel 1 (
  echo ImageMagick is not installed, or "magick" cannot be run from the command line.
  goto :end
)

rem The first argument is the target when it exists; otherwise it is the area, and the target is the current folder
set "target=%~1"
set "geom=%~2"
set "gravity=%~3"
if "%target%"=="" set "target=%cd%"
if exist "%target%" goto :args
set "gravity=%~2"
set "geom=%~1"
set "target=%cd%"
:args
if "%geom%"=="" set /p "geom=Area to keep (e.g. 1920x1080+0+120): "
if "%geom%"=="" goto :end
rem Without an offset, ImageMagick cuts the image into tiles of that size, so always give one
if "%geom:+=%"=="%geom%" if "%geom:-=%"=="%geom%" set "geom=%geom%+0+0"
set "grav="
if not "%gravity%"=="" set "grav=-gravity %gravity%"
if exist "%target%\" goto :folder

set "single=1"
for %%f in ("%target%") do (
  set "file=%%~ff"
  set "base=%%~dpnf"
  set "name=%%~nf"
  set "nameext=%%~nxf"
  set "ext=%%~xf"
)
call :one
goto :end

:folder
rem File names can contain characters that cmd treats specially (& %% ! ^).
rem They are copied into variables here, while delayed expansion is off (so "!" stays as it is),
rem and :one reads them only with delayed expansion (!file!), which never re-parses the value.
for /r "%target%" %%f in (*.jpg *.jpeg *.png *.webp *.gif *.tif *.tiff *.bmp *.avif *.heic *.heif) do (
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
if /i "!name:~-5!"=="-crop" goto :output
set "outext=!ext!"
if /i "!ext!"==".heic" set "outext=.jpg"
if /i "!ext!"==".heif" set "outext=.jpg"
set "out=!base!-crop!outext!"
if exist "!out!" goto :done
echo Crop: !file!
magick "!file!" -auto-orient !grav! -crop !geom! +repage "!out!"
if errorlevel 1 goto :failed
goto :eof

:output
rem Said only for a single file; in a folder, every "-crop" file would be listed again
if defined single echo Skip [output of this bat]: !nameext!
goto :eof

:done
echo Skip [already cropped]: !nameext!
goto :eof

:failed
rem Remove the unfinished file, so that the next run tries again
if exist "!out!" del "!out!"
echo Failed: !file!
goto :eof
