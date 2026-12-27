# Changelog

All notable changes to this project will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
## [3.38.3] - 2026-12-27

### Fixed

- When moving to the next or previous image in the lightbox, a broken image icon and a file name flashed in the middle of the screen before the image appeared

## [3.38.2] - 2026-12-26

### Changed

- In "Convert to..." in the lightbox, the Download button now reads "Download zoomed area" while an image or video is zoomed in and the chosen format saves only the zoomed area. The note "Saves only the zoomed area" next to the button is no longer shown

## [3.38.1] - 2026-12-25

### Changed

- "Convert to..." in the lightbox now shows "Saves only the zoomed area" next to the Download button while an image or video is zoomed in and the chosen format saves only the zoomed area, so it is clear that zooming in and saving crops the image

## [3.38.0] - 2026-12-20

### Added

- A file name list view in the gallery. The layout button in the header now switches between the default view, the tile view, and the file name list in turn. The list shows one file per row, with a thumbnail the size of the text in front of the file name; a file name too long for the gallery width is cut off with an ellipsis. Clicking a file opens it in the lightbox, as in the other views. The thumbnail size slider changes the text size (12px to 20px, 16px in the middle). Videos do not play on hover in this view. A thumbnail that is still loading shows a spinner, and one that failed to load or cannot be played shows a red ×

### Changed

- The star button in the lightbox now turns the same gray as the other buttons on hover. Previously, the change was faint

### Fixed

- When some images failed to load in the gallery, the message was in English even when the UI was in Japanese

## [3.37.0] - 2026-12-06

### Added

- A file info button in the lightbox header (the I key also opens it). It shows the file name, format, dimensions, duration (videos), file size, and last-modified time. For JPEG, HEIC/HEIF, and TIFF, it also shows EXIF data such as the date taken, camera, lens, exposure settings, and location (for PNG, WebP, and AVIF, only when the file has EXIF data). The info shown can be copied as JSON. A playing video pauses while the file info is open and resumes when it is closed. Not available in image diff mode or during a slideshow

### Changed

- Gray text buttons in dialogs, such as the buttons in the Settings dialog, now have a white border like the other buttons, and larger text (16px). Previously, the border was a faint gray

## [3.36.6] - 2026-12-05

### Fixed

- When an image or video was zoomed in the lightbox, dragging did not move the area shown. This happened because recent versions of Chrome changed how canvas elements behave

## [3.36.5] - 2026-12-04

### Fixed

- In the gallery, JPEG photos taken in portrait orientation (such as with smartphones and cameras) are now shown with their portrait size and shape. Previously, the size shown under the thumbnail was the landscape one, and in the tile view the photo got a landscape tile that cut off its top and bottom. Thumbnails of such photos that were already saved keep the landscape size and shape; to correct them, press "Delete thumbnails of this gallery" in the Settings tab in that gallery, then save the thumbnails again

## [3.36.4] - 2026-12-01

### Changed

- The message next to the convert menu at the top, such as the one saying that gallery thumbnails were saved, is now also cleared when you switch to another window or app. While alt text is being generated, the progress shown there stays. Previously, it stayed when you switched to another window or app

## [3.36.3] - 2026-12-01

### Fixed

- Lightbox shortcut keys (L, R, Z, C, 1) no longer work when pressed together with Ctrl, Alt, or the Windows key (the Command key on Mac). Previously, for example, copying text with Ctrl+C also toggled the checker background

## [3.36.2] - 2026-11-30

### Changed

- Text buttons, such as the buttons in the Settings dialog, now turn a lighter gray when the pointer is over them, the same gray as the other gray buttons. Previously, the color barely changed

### Removed

- The empty captions track of the lightbox video. It had no captions

## [3.36.1] - 2026-11-30

### Changed

- The message saying that saved thumbnails were deleted in the Settings tab is now shown in green. Previously, it was shown in the same color as other text
- The message saying that gallery thumbnails were saved from the convert menu is now shown in green. When some thumbnails could not be saved, the whole message is shown in the error color. Previously, it was always shown in the error color

### Fixed

- When deleting saved thumbnails in the Settings tab fails, or there is nothing to delete, the message is now shown in the error color. Previously, it was shown in the same color as other text

## [3.36.0] - 2026-11-30

### Added

- Pressing "Delete saved thumbnails" in the Settings tab now opens a confirmation dialog over the Settings dialog, showing how many thumbnails will be deleted and how much space they use. The thumbnails are deleted only when "Delete" is pressed. When none are saved, a message says so instead of opening the dialog

### Changed

- When deleting saved thumbnails in the Settings tab fails, or there is nothing to delete, the message is now shown in the error color. Previously, it was shown in the same color as other text

## [3.35.1] - 2026-11-29

### Changed

- Deleting the saved thumbnails of the gallery shown is now the "Delete thumbnails of this gallery" button, next to "Delete saved thumbnails" under "Auto-save thumbnails" in the Settings tab. The result is shown below the buttons, and "Saved now" is updated. Previously, it was "Delete saved gallery thumbnails" under "All" in the convert menu at the top

## [3.35.0] - 2026-11-29

### Added

- "Delete saved gallery thumbnails" after "Save gallery thumbnails" under "All" in the convert menu at the top. Pressing the download button deletes only the saved thumbnails of the files shown in the gallery. The thumbnails on screen stay until the folder is opened again. The result is shown to the right of the download button

## [3.34.1] - 2026-11-29

### Changed

- Saved thumbnails now show faster in folders with many files. They are read in bulk and shown before the thumbnails that still need to be created. Previously, saved thumbnails waited in the same queue as the ones being created, so they were read one at a time

## [3.34.0] - 2026-11-29

### Added

- "Storage limit" under "Auto-save thumbnails" in the Settings tab, to choose how much space saved thumbnails can use: 1, 2, 4, or 8 GB (4 GB by default). Previously, the limit was fixed at 1 GB. Lowering the limit deletes the excess right away, starting with the thumbnails unused for the longest time

### Fixed

- The Settings tab of the "Settings & Information" dialog now shows from the top each time the dialog is opened. Previously, it kept the scroll position from the last time

## [3.33.1] - 2026-11-29

### Changed

- When rotating and saving a video of 2 GB or more fails, the message now says that videos of that size can be too large to rotate and save in the browser. Previously, it only said that the conversion failed

## [3.33.0] - 2026-11-29

### Added

- "Save gallery thumbnails" at the end of "All" in the convert menu at the top. Pressing the download button saves the thumbnails shown in the gallery in the browser, whether or not auto-save is enabled. Thumbnails still being created are saved when they are ready. The result is shown to the right of the download button

### Changed

- "Saved thumbnails" in the Settings tab is renamed "Auto-save thumbnails", and is now disabled by default. Thumbnails already saved are still used while it is disabled

## [3.32.1] - 2026-11-29

### Changed

- When "Saved thumbnails" is disabled in the Settings tab, thumbnails already saved are now still used until you delete them. Only saving new thumbnails stops. Previously, saved thumbnails were not used either

## [3.32.0] - 2026-11-26

### Added

- Gallery thumbnails are now saved in the browser, so a file you have seen before shows its thumbnail right away, even after opening another folder or restarting the browser. A file counts as the same when the opened folder's name, its path within that folder, its size, and its last-modified time all match. Files received from HeV Sender, and files dropped without a folder, are not saved. Up to 1 GB is saved in total; when that is exceeded, the thumbnails unused for the longest time are deleted first. "Saved thumbnails" in the Settings tab turns this on or off (on by default), shows how many thumbnails are saved and how much space they use, and has a button to delete them all

## [3.31.2] - 2026-11-19

### Fixed

- Screen readers now read the symbol on the lightbox's Star button (☆ or ★) and on the Play/Pause button shown while a video is zoomed (▶ or ⏸), followed by the button's name. Previously only the name was read, so a sighted person calling a button by its symbol, such as "the white star", might not be understood

## [3.31.1] - 2026-11-19

### Changed

- The Download button in the gallery header is now an icon-only button with a download icon, instead of a folder icon and the text "Download". Hovering over it shows "Download" as a tooltip, and screen readers still read it as "Download"

## [3.31.0] - 2026-11-03

### Added

- Files can now be starred. In the lightbox, the star button at the far left of the bottom bar (or the S key) toggles the star on the current file, and starred files show a ★ in the top-left corner of their gallery thumbnail. Stars are saved in the browser by the opened folder's name and the file's path within it, so renaming or moving a file or folder removes its star. Files received from HeV Sender, and multiple files dropped without a folder, cannot be starred
- The filter box in the gallery header now shows a "Starred" option when focused. Choose it to show only starred files, and choose it again to turn it off. It works together with filtering by filename, and the file count shows how many files match. When no file in the folder is starred, a message says so

### Fixed

- Screen readers now read the gallery's grid thumbnails in the UI language. Previously they were always read in English

## [3.30.3] - 2026-10-27

### Changed

- Video thumbnails no longer use frames from the beginning of the video. The first 30% of the video (up to one minute) is skipped, and the thumbnail is taken from that point onward (trying the 40%, 55%, and 70% points next if the frame is blank, too dark or bright, or flat). This avoids opening title cards, credits, and ads, so a folder of videos from the same series no longer fills up with identical thumbnails. WMV and AVI thumbnails are still taken from the first 3 seconds. The same frame is used by the "Thumbnail" option in the video conversion menu
- Removed the redundant `rel="noopener"` from the GitHub Issues link (links opened with `target="_blank"` already behave this way in current browsers). No change in behavior

## [3.30.2] - 2026-10-21

### Removed

- Leftover code that closed the lightbox when its background was clicked (light dismiss). The lightbox is not meant to close that way, and a normal click on the background never triggered it, so there is no change in everyday behavior

## [3.30.1] - 2026-10-21

### Fixed

- Releasing the mouse outside the image or video while dragging to select a zoom area no longer closes the lightbox. The selection is applied as if the edge had been pointed at, as intended. The same applies to any drag that starts inside the lightbox and ends over the background, such as moving the zoomed area

## [3.30.0] - 2026-10-10

### Added

- The zoom area can now be selected with the keyboard as well as by dragging. Entering zoom mode moves focus to the selection area; press Enter to start with the middle 50% of the image or video selected, then use the arrow keys to move it and Shift+arrow keys to resize it around its center (Right/Up to enlarge, Left/Down to shrink), both in steps of 5%. When the selection reaches an edge of the image or video, it keeps its size and its center shifts instead. Press Enter to zoom in, after which the arrow keys move the zoomed area, or Esc to cancel the selection and stay in zoom mode. Mouse selection is ignored during a keyboard selection, and screen readers announce the selection's position and size

## [3.29.0] - 2026-10-10

### Added

- While zoomed in, the zoomed area can now be moved without changing the zoom level: drag it (the cursor shows a grab hand), click a point to bring it to the center, or press Tab to focus the zoomed view and use the arrow keys. It stops at the edges of the image or video, and works for both images and videos, playing or paused. Converting while zoomed uses the area after moving, and any alt text already shown is cleared when the area moves, since it describes the previous area

## [3.28.0] - 2026-10-10

### Added

- While a video is zoomed, a playback control bar (play/pause, seek bar, and current time / duration) now appears in the center of the bar at the bottom of the lightbox, since the video's own controls are hidden during zoom. The arrow keys on the seek bar move 5 seconds at a time, and Esc still releases the zoom

### Removed

- The keyboard shortcut hint at the bottom of the lightbox (the shortcuts themselves are unchanged and are described in the guide)

## [3.27.1] - 2026-10-05

### Changed

- Changed the character encoding declaration from `<meta charset="UTF-8">` to the lowercase `<meta charset="utf-8">`, following the example in the HTML Standard (§4.2.5 The meta element). No change in behavior

## [3.27.0] - 2026-09-03

### Added

- AVI video support, handled exactly like WMV: no browser can demux the RIFF/AVI container regardless of the codec inside it, so it's converted to MP4 via the same shared ffmpeg.wasm engine, only when "Convert and play" is pressed in the lightbox. Gallery thumbnails are made the same way (extracting a single frame from a head-truncated conversion), and AVI is excluded from slideshow, hover playback, and the conversion menu even after converting, just like WMV

## [3.26.0] - 2026-09-03

### Added

- M4V video support. Since an M4V file is essentially an MP4 container, it's treated as a native video file with no conversion step — thumbnail generation, hover playback, slideshow, and the Sound/Thumbnail/Rotate conversion menu all apply. Its gallery badge always reads "M4V(MP4)" to show how it's being treated; a DRM-protected file that can't actually be decoded falls back to the same "can't play this in this browser" badge used for other unplayable video formats, and keeps its original extension (rather than "M4V(MP4)") both in the badge and when included in a zip export

## [3.25.1] - 2026-08-23

### Fixed

- Opening a folder that takes a while to scan (Open Folder, drag-and-drop, or a bookmark) no longer leaves a stale lightbox open. Previously, since loading doesn't block interaction with the currently-shown folder, you could open the lightbox on one of its files while the new folder was still loading; once loading finished, the gallery underneath switched to the new folder but the lightbox kept showing the old file, out of sync with what was actually loaded. The lightbox now closes automatically the moment a new folder finishes loading

## [3.25.0] - 2026-08-22

### Added

- MKV video support: opening one in the lightbox converts it to MP4 automatically in the background — a fast container remux when the codec is natively supported, falling back to full re-encoding otherwise, with a progress bar and cancel button shown only if it takes a moment. Gallery thumbnails are extracted directly from the source file, without a full conversion. A file needing the slower re-encoding, or whose codec the browser can't decode at all (e.g. the old MPEG-4 Part 2 "mp4v"), is marked with a badge — the latter showing the same "can't play this in this browser" badge used for other unplayable video formats, and skipping straight to that message in the lightbox instead of attempting a conversion known to fail. Once converted, an MKV is shown as "MKV(MP4)" in its badge and behaves exactly like a native video file for the rest of the session — slideshow, hover playback, and the Sound/Thumbnail/Rotate conversion menu all included

### Changed

- The lightbox's rotate button (`R`) now rotates 90° clockwise instead of counter-clockwise

### Fixed

- "Export as zip" (convert subject "All") now uses the real format's extension for a file whose actual content differs from its name — a HEIC that's actually JPEG/PNG/GIF, or an MKV already converted to MP4 this session — instead of keeping the original extension

## [3.24.1] - 2026-08-22

### Changed

- Recolored gallery thumbnail badges: video files now get green (freed up from ICO, which now uses the plain default badge style instead), and "can't play this in this browser" moves from red (previously shared with PDF, which was misleading) to orange. A video badge for a file that needs converting before it can play (currently WMV) also shows in black text, to flag that it isn't a normal ready-to-play video

### Fixed

- Gallery thumbnail badges (the small file-type label in the corner) used semi-transparent white text, which pushed the effective contrast below the required minimum against every colored badge (HEIC, video, PDF, and "can't play this in this browser") — all were failing. Text is now fully opaque

## [3.24.0] - 2026-08-22

### Added

- A "Rotate" option in the lightbox's video format menu (90° clockwise, 180°, or 90° counter-clockwise): saves a copy of the video rotated by rewriting the container's rotation metadata, without re-encoding, so it finishes almost instantly. The output keeps the source's own container format (MP4/MOV/WebM). Verified against real players (Windows Media Player, Movies & TV, Photos, VLC, ACDSee), all of which read the rotation metadata correctly

## [3.23.5] - 2026-08-19

### Changed

- Deepened the bookmark icon's notch and enlarged it from 14x14 to 18x18px so it reads more clearly as a bookmark shape

## [3.23.4] - 2026-08-19

### Changed

- The tree and gallery scrollbar color changed from a dark navy blue to the app's accent blue, with a lighter shade on hover

## [3.23.3] - 2026-08-18

### Fixed

- Folders opened by dragging and dropping them in showed every directory in the tree as expandable, even ones with no subfolders at all, until you actually opened them and found them empty. Drag-and-drop now reads the whole folder tree upfront too, the same way bookmarks already did, so the expand arrows are accurate from the start

## [3.23.2] - 2026-08-18

### Fixed

- Opening a bookmarked folder showed every directory in the tree as expandable, even ones with no subfolders at all, until you actually opened them and found them empty. Bookmarks now read the whole folder tree before showing it, so the expand arrows are accurate from the start

## [3.23.1] - 2026-08-18

### Changed

- The bookmarks toggle button's icon changed from "▼" to a bookmark-shaped icon

## [3.23.0] - 2026-08-18

### Added

- A bookmarks dropdown (▼) next to "Open Folder": save frequently used folders and reopen them later without browsing to them again. Adding one opens a native folder picker; reopening only needs a quick permission confirmation instead. Uses the File System Access API, so it's available in Chromium-based browsers only (Chrome, Edge, etc.) — attempting to add a bookmark in an unsupported browser shows an explanation instead of hiding the button

### Fixed

- Icon buttons (reload, slideshow, layout toggle, the bookmarks toggle, dialog close buttons, and the lightbox's zoom/rotate/checker/actual-size/loop/close buttons) had a transparent background, so their contrast depended entirely on whatever was behind them. They now have their own opaque background
- The primary "Open Folder" button had a transparent border, relying solely on its fill color's contrast against the toolbar. It now has a defined border color of its own

## [3.22.2] - 2026-08-17

### Fixed

- The length shown for a WMV in the lightbox was far too short for large files — a 59-minute video was reported as 1 minute 39 seconds. Only the first 32MB of a file is handed to the converter when making its thumbnail, and ffmpeg was estimating the length from that fragment alone. The real length is now read directly from the ASF header, which carries it in the first few kilobytes
- Lengths of an hour or more were spelled out in minutes ("60 min 13 sec"); they now use hours, and any unit that comes to zero is left out ("1 hr 13 sec" rather than "1 hr 0 min")

## [3.22.1] - 2026-08-16

### Added

- Thumbnails now say "Loading thumbnail…" beside the spinner while they are being prepared, so slow formats (HEIC, TIFF, WMV) no longer look like nothing is happening. At the smallest thumbnail size the spinner is shown alone, and results such as "Failed to load" are always shown regardless of size. For the first WMV, the converter's download and start-up are reported as their own steps before that

### Fixed

- WMV thumbnails were mostly not generated at all. Asking ffmpeg for a single frame (`-frames:v 1`) makes it hang on many files — the decoding itself is fine, it is the "stop right after one frame" path that never returns. Thumbnails are now made by converting the first few seconds to MP4 (the same path the lightbox conversion already takes, which always worked) and then picking a frame from it with the viewer's regular video-thumbnail routine, so the usual handling that avoids dark openings applies to WMV as well
- A converted or extracted result could crash the next one with "memory access out of bounds": ffmpeg shuts its runtime down after a single run, so the instance is now created fresh for each job and discarded afterwards. The 31MB converter itself is still fetched only once
- A thumbnail for a large WMV took as long as it took to hand the whole file over to the converter — about 30 seconds for a 1GB file. Only the first 32MB is passed now, since just the opening seconds are needed, bringing it down to a few seconds
- The status text shown on a thumbnail while it loads was too dim (about 5.1:1) for something that reports progress; it is now brighter (about 7:1)
- The WMV badge on gallery thumbnails came in two colours: grey while the thumbnail was still queued, turning orange once its extraction started. The badge is now orange from the start, like the other video formats

## [3.22.0] - 2026-08-16

### Added

- Support for the WMV format. No browser can decode WMV (ASF + WMV3/VC-1), so ffmpeg.wasm (loaded from CDN) does the decoding inside your browser — nothing is uploaded. Thumbnails are extracted a frame at a time, and in the lightbox a WMV is not played as it is: a panel states how long the video is and offers a "Convert and play" button, which converts the whole file to MP4 and plays the result. The converter is about 31MB and is fetched the first time a WMV needs it; converting takes roughly as long as the video itself (measured at 0.7× the running time for a 1080p clip) and shows a progress bar, an estimate of the time left, and a cancel button. A converted video is kept for the rest of the session, so reopening it plays immediately. Slideshow, hover playback, and the conversion features do not cover WMV

### Fixed

- Moving to the previous/next file during a slideshow could land on a file the slideshow does not cover — PDF, and now WMV. Advancing automatically already skipped those files; manual navigation now skips them as well. The counter in the header also shows the position among the slideshow's own targets, instead of counting every file in the gallery

## [3.21.2] - 2026-08-08

### Fixed

- Drag-to-select zoom now clamps vertically the same way it already did horizontally: dragging past the top or bottom edge of the image or video counts as pointing at that edge. The drag used to be tracked only within the selection canvas — which stops short of the lightbox header and info bar — so a selection extended above or below the media was not registered, and releasing the button there discarded it entirely. Dragging over the left/right nav buttons now works the same way

## [3.21.1] - 2026-08-06

### Fixed

- During hover playback of a video thumbnail, the filename bar was hidden behind the playing video. It now comes to the front while the mouse pointer is over the bar itself, so the filename can be read without stopping playback (the video stays fully visible while the pointer is anywhere else on the thumbnail)

## [3.21.0] - 2026-08-05

### Added

- Hover playback for video thumbnails: while the mouse pointer (or keyboard focus) rests on a video thumbnail, the video plays muted and looped at that thumbnail's size, and stops as soon as you move away. Playback starts after a short delay so that merely passing the pointer over thumbnails doesn't trigger it, and only one thumbnail plays at a time
- A "Video thumbnail hover playback" setting in the Settings tab to turn the above on or off. The initial value follows the system's reduced-motion preference: disabled when reduce is requested, enabled otherwise

## [3.20.0] - 2026-07-26

### Fixed

- TIFF files now actually display. TIFF has been listed as a supported format since v1.0, but rendering relied on the browser's native decoder — which Chrome does not have (among major browsers, only Safari decodes TIFF) — so every TIFF failed to load. TIFFs are now decoded with UTIF.js (loaded from CDN) in a Web Worker, covering thumbnails, the lightbox, and conversion. Conversion decodes losslessly; for display, TIFFs with an alpha channel keep their transparency. Common compressions (uncompressed, LZW, PackBits) and multi-page TIFFs (the largest page is shown) are supported
- The "No files are checked for export" error of the zip export now clears as soon as any file is checked again (or "Select all" is pressed). Previously it stayed until the subject, format, or folder was changed

## [3.19.0] - 2026-07-26

### Added

- File selection for "Export as a Zip": while the format is selected, every gallery thumbnail shows a checkbox in its top-left corner, all checked by default. Untick the files you don't need and download — only the checked files are bundled. The selection resets to all-checked when the format is re-selected or when you move to another folder
- "Select all" / "Clear all" text buttons next to the Download button while the zip format is selected. They switch all currently shown (filtered) files at once — handy for picking just a few files out of many

## [3.18.1] - 2026-07-23

### Changed

- Japanese label of the lightbox convert menu item "PDF (individual pages)" changed from 「PDF(ページごと)」 to 「PDF(ページごとに)」 to avoid misreading 「ごと」 as "whole pages included" (English label is unchanged)

## [3.18.0] - 2026-07-21

### Added

- Support for the `.jfif` extension. JFIF files are JPEG, so they are viewed, converted, and given alt text just like `.jpg` / `.jpeg`

### Changed

- Conversion preview (WebP/JPEG) now follows a confirmed zoom: previewing while zoomed compares the zoomed region (original vs converted), and exiting the preview returns to the zoomed view. Previously, starting a preview exited the zoom and always compared the full image

## [3.17.2] - 2026-07-21

### Fixed

- While zooming in the lightbox — both during crosshair selection and after a zoom is confirmed — the single-file convert dropdown was covered by the zoom display and its items couldn't be clicked. The convert menu now layers above the zoom display, so conversion works during zooming too
- When a zoom is confirmed in the lightbox, generating alt text and exporting a video thumbnail now target the zoomed region (previously they always used the full, un-zoomed media), matching how conversion already saves the zoomed region

## [3.17.1] - 2026-07-19

### Fixed

- Pressing Esc during a conversion preview (JPEG/WebP comparison) closed the whole lightbox; it now exits only the preview and returns to the original image, consistent with how Esc releases zoom before closing

## [3.17.0] - 2026-07-18

### Added

- A "(Cancel)" button next to the progress indicator while bulk alt text export is running: generating alt text for a large number of images can take a long time, and cancelling now stops the run after the image currently being processed and downloads a JSON containing everything generated up to that point. If nothing has been generated yet, no file is downloaded

## [3.16.0] - 2026-07-18

### Added

- The output language of AI-generated alt text can now be set independently of the UI language: a new "Alt text language" select in the Settings tab offers Japanese, English, Chinese, Korean, French, German, and Spanish. While no language is selected (the "Select language" placeholder), the output follows the browser language — Japanese for Japanese browsers, English otherwise. Previously the output language always followed the app's UI language setting

### Changed

- The "Language" section in the Settings tab is renamed "UI language" to distinguish it from the new alt text language setting

## [3.15.0] - 2026-07-18

### Added

- The viewer can now receive files from the new companion Chrome extension [HeV Sender](chrome-extension/README.md) (v1.0.0): the extension collects images, videos, and PDFs from the page you are viewing and opens them in the viewer. Reception uses postMessage, accepts messages only from the window that opened the viewer, and shows the received files as a folder named after the source site

## [3.14.0] - 2026-07-18

### Added

- A "Keyboard shortcuts" section in the Settings tab: the lightbox single-key shortcuts (Z, R, C, 1, L) can now be disabled (they are enabled by default). Single-key handlers are convenient for mouse-centric use, but they can capture keys that screen readers and other assistive technologies rely on, so this provides a way to turn them off (WCAG 2.1.4). Arrow keys and Esc always work, the key hints at the bottom of the lightbox follow the setting, and the choice is remembered across sessions

## [3.13.1] - 2026-07-18

### Fixed

- Turning the checker background on for a still image and then navigating to a video left it stuck on with no way to turn it off: the checker button had been removed from the video header in the past as meaningless for videos, while the on/off state persists across navigation. That removal is now reverted and the button is shown for videos again (between the rotate and actual-size buttons, with the C shortcut back in the hints) — the checker background is genuinely useful for videos too, making the frame boundary obvious in dark or moody footage

## [3.13.0] - 2026-07-18

### Changed

- Videos now behave like still images in the lightbox: they open "as large as possible" by default (small videos are scaled up to fill the available space), and the actual-size button 👁 (keyboard shortcut: 1) now works for videos too. A video that doesn't fit in the lightbox can be scrolled to see every part at 1:1, with the same keyboard-focusable scroll area as images
- The interactions also match still images: mutually exclusive with zoom mode, rotation, and slideshows; the actual-size state persists while navigating between files with ← → (including across images and videos) and resets when the lightbox is closed

## [3.12.0] - 2026-07-17

### Added

- Actual-size (1:1) toggle button 👁 in the lightbox header, between the checker-background button and the close button, with the keyboard shortcut 1. It shows the image at its natural size — for small images that would blur when enlarged, or for checking the real dimensions of icons such as ICO files — and pressing it again returns to the default fit view. An image that doesn't fit in the lightbox can be scrolled to see every part at 1:1 (the initial position is the center of the image); the scroll area is keyboard-focusable, so it can also be scrolled with the arrow keys
- The actual-size state persists while navigating between files with ← → and resets when the lightbox is closed. It is mutually exclusive with zoom mode, rotation, and slideshows: starting any of those turns actual-size off, and turning actual-size on resets rotation

### Changed

- Still images now open "as large as possible" by default: images smaller than the lightbox are scaled up to fill the available space (matching how the preview / diff comparison view already behaved), while larger images are scaled down to fit as before
- The key hints at the bottom of the lightbox are now right-aligned, keeping them clear of the convert controls on the left

## [3.11.0] - 2026-07-17

### Changed

- The lightbox format menu is now a custom menu (WAI-ARIA APG Menu Button pattern) instead of a native `<select>`: previewable lossy formats (WebP/JPEG, normal and High compression) are marked with ▸, and hovering (or pressing →) opens a submenu with "Preview". Choosing "Preview" runs the preview immediately and the closed menu reads e.g. "WebP (High compression) Preview"; choosing the format itself selects it without previewing
- As a result, the separate Preview button is gone: which formats are previewable is visible before selecting, and the Download button no longer shifts position when a lossy format is chosen
- Keyboard support follows the APG menu pattern: ↑ ↓ move (wrapping), → opens the submenu, ← returns to the parent item, Home / End jump, Enter / Space activates, Esc closes the menu (arrow keys and Esc no longer leak through to lightbox navigation while the menu is open). Navigating to another file drops the "Preview" state back to the plain format selection
- Removed the tooltip (`title`) from the image-diff / preview comparison box, avoiding a browser rendering glitch where the tooltip could stay stuck on screen while the divider follows the mouse

## [3.10.0] - 2026-07-17

### Added

- Conversion preview in the lightbox: when a lossy format (WebP, WebP High compression, JPEG, JPEG High compression) is selected, a Preview button appears next to Download. It converts in memory and overlays the original and the result using the image-diff comparison view (divider follows the mouse, click to lock), with badges showing the format and file size of each side (e.g. "Original 1.8 MB" vs "WebP (High compression) 240 KB"). Press Preview again, change the format, or navigate away to return to the normal view
- Downloading while a preview of the same file and format is shown reuses the already-encoded result instead of converting again
- PDFs opened in the lightbox now offer "PDF (individual pages)" in the convert menu, splitting the file into one PDF per page and downloading them as a zip (a one-page PDF downloads as a single file). Pages are extracted as-is via pdf-lib, without re-rendering

### Changed

- Convert error messages in the header and lightbox are now cleared when the format (or subject) dropdown is operated again, so a stale error can't be mistaken for the result of the latest action
- Settings & Information dialog legibility: section headings (and the Language legend) are now full-color with an accent bar on the left instead of muted gray, tab labels are always full-color with the selected tab shown in bold, headings and tabs use a 16px font size (the minimum for Japanese text), the Guide's convert and keyboard sections now use proper subheadings (Images / Video / PDF and Folder tree / Gallery / Lightbox) instead of run-in paragraph labels, and the dialog is wider (max 600px instead of 480px) to suit the longer Guide content

### Fixed

- Converting (and previewing) a file with a `.heic` extension whose actual content is another format, such as HEIC(JPEG), always failed: the converter chose the decoder by file extension, while the viewer already detected the real type. Both now use the same real-type detection

## [3.9.1] - 2026-07-17

### Changed

- Video thumbnails now prefer a frame from the very beginning of the video (≈0.1s), so the gallery roughly matches what file explorers show. If the opening frame isn't a good representative — nearly solid color, badly under/over-exposed, or a flat title card — it falls back to the 10% mark and then to deeper points. The check now combines luminance variance, mean luminance, and local contrast (thresholds calibrated against real problem samples), since noisy near-black frames and gradient title cards could previously pass as "has content"

### Fixed

- Some videos produced an all-black thumbnail even though they have visible content: the frame was captured immediately on `seeked`, before the sought frame was actually presented (noticeable on cold seeks into large files). Capture now waits for frame presentation via `requestVideoFrameCallback`
- Restored the 1-second cap on the 10%-mark seek position from the 3.4.0 spec, which had been unintentionally dropped in 3.4.1's multi-candidate rework

## [3.9.0] - 2026-07-16

### Added

- Alt text generation using Chrome's built-in on-device AI (Gemini Nano, Chrome 148+) — nothing is sent to any server, in keeping with HEIC etc Viewer's local-only principle. Works with JPEG, PNG, WebP, GIF, SVG, and AVIF (formats usable in `<img>`); the output language follows the UI language, animated GIFs are described from their first frame, and SVGs are rasterized before being shown to the model
  - Bulk: selecting "All" as the convert subject now offers "Export alt text (AI)", which generates alt text for every eligible image in the gallery (with an n / m progress display) and downloads a JSON file mapping each filename to its alt text, in the current gallery order; files that fail are skipped and counted
  - Per-file: the lightbox "Convert to..." menu now offers "Alt text" for images — the Download button becomes ✨Generate while it's selected, and the result appears in the lightbox with a Copy button instead of being saved to a file
  - On unsupported environments the options remain visible, and running them explains the requirements (Chrome 148+, 22+ GB free disk space, more than 4 GB of VRAM, 16+ GB of RAM); the first run shows the model download progress
  - A "Alt text generation (AI)" section was added to the dialog's Guide tab
- Since "All" now has two entries, its format dropdown starts with a "Convert to..." placeholder like the other subjects

### Changed

- Error and completion messages in the header and at the bottom of the lightbox (including the new "Copied!" message) now sit on an opaque backing, so they stay readable even when they appear over other text or the image
- The lightbox "Convert to..." menu now resets to its placeholder when the lightbox is closed, instead of remembering the last choice into the next session (it still persists while navigating between files)

### Fixed

- The Download button in the header and the lightbox's Download / Generate / Copy buttons had a transparent background and a semi-transparent border, so their contrast depended on whatever happened to be behind them; they now use opaque colors
- The lightbox's "This video has no audio track" and one "Conversion failed" error message were hardcoded in English and never translated

## [3.8.0] - 2026-07-16

### Added

- The lightbox rotate button (↶) and `R` shortcut now also work for still images, not just videos: each press rotates 90° counter-clockwise, and returning to upright clears the rotation. Rotation is unavailable in zoom mode (and hides the zoom button while rotated, as with videos), resets when navigating to another file or closing the lightbox, and doesn't apply to PDFs or image-diff view. The still-image hint line now lists `R: Rotate` after `Z: Zoom`

### Fixed

- Stopping a slideshow while an image-diff pair is shown no longer brings back the zoom button, which is unavailable in diff view
- Rotated media could be distorted in tall windows where the `max-width: 100%` cap overrode the computed size; the cap is now lifted while rotated

## [3.7.1] - 2026-07-12

### Changed

- The drag & drop overlay's background is now much more opaque (dark at 80% opacity, instead of a nearly transparent accent tint), and its "Drop folder here" message and folder icon are much larger (32px / 64px, up from 14px / 18px), so the prompt is clearly readable over any gallery content

### Fixed

- Added a visually hidden `h1` ("HEIC etc Viewer") at the top of the page; the document previously had `h2` section headings but no `h1`

## [3.7.0] - 2026-07-12

### Added

- UI language switching between English and Japanese: a "Language" setting in the Settings & Information dialog, remembered in localStorage. The first visit follows the browser language, and `<html lang>` now tracks the selected language (it was previously stuck at `ja` while the UI was English)
- The Settings & Information dialog is now organized into three tabs — Settings (language), Guide (the previous dialog content), and About (license, copyright, and a link to GitHub Issues) — following the WAI-ARIA APG Tabs pattern. It always opens on the Settings tab, and keeps a fixed height (60% of the viewport, centered) so switching tabs doesn't shift the layout

### Changed

- The lightbox `Esc` hint now reflects what `Esc` actually does: "Close / Release&Exit zoom" normally, "Stop slideshow" during a slideshow, and just "Close" for PDFs and image-diff view
- The hint line's spacing no longer relies on full-width space characters (now laid out with CSS), so it renders consistently regardless of font
- The empty state now says "Drag & drop a folder here" instead of "Drag a folder here"
- The lightbox dialog's accessible name changed from "Media viewer" to "Lightbox"
- The filename filter input is wider, to fit the longer Japanese placeholder

### Removed

- The "Size" sort option: file sizes are unavailable for drag & dropped folders (the sort silently did nothing there), and sorting by size had little practical use
- The checker-background toggle (button and `C` shortcut) while viewing PDFs, where it had no visible effect

### Fixed

- The slideshow button's `aria-label` now toggles along with its `title` when a slideshow starts and stops (it was stuck at "Start slideshow")
- The zoom button's `aria-label` now follows its three states (zoom / exit zoom mode / release zoom) instead of staying "Zoom mode"

## [3.6.0] - 2026-07-11

### Added

- Full keyboard navigation in the folder tree, based on the WAI-ARIA APG treeview pattern: `↑` `↓` move between visible folders, `→` expands a closed folder, `←` collapses an open folder, `Home`/`End` jump to the first/last visible folder, and typing a character jumps to the next folder whose name starts with it
- Pressing `Enter` or `Space` again on the already-selected folder, or `→` on it when there is nothing left to expand, moves keyboard focus into the gallery (to the first item, or to the "no supported files" message when the folder has none); pressing `←` anywhere in the gallery moves focus back to the selected folder in the tree
- An `R` keyboard shortcut in the lightbox that rotates the video 90° counter-clockwise, same as the ↶ button (videos only)
- A "Keyboard operation" section in the Settings & Information dialog describing the folder tree, gallery, and lightbox keyboard controls — previously the only keyboard reference was the hint line at the bottom of the lightbox, which is hidden from screen readers

### Changed

- The folder tree is now a single Tab stop (roving tabindex): `Tab` enters the tree on the selected folder and one more `Tab` leaves it into the gallery, instead of tabbing through every folder row and its disclosure triangle individually
- Rebuilt the tree's markup as a semantic `<ul role="tree">` / `<li role="treeitem">` / `<ul role="group">` hierarchy with `aria-level`, `aria-setsize`, `aria-posinset`, `aria-expanded`, and `aria-selected`, so screen readers announce folder depth, position, and state correctly
- The disclosure triangle (▶) is now a pointer-only control hidden from assistive technology; keyboard users expand and collapse with the arrow keys on the folder itself
- The keyboard-hint line at the bottom of the lightbox now matches the file being shown (videos: `Z` / `R` / `L`, images: `Z` / `C`, PDFs: `C`) instead of always listing the same keys, and shows only `← →` and `Esc` during a slideshow

### Fixed

- The `L` (loop) shortcut no longer silently toggles the loop state while viewing images or PDFs, the `C` (checker background) shortcut no longer switches the background while viewing videos, and the `Z` (zoom) shortcut no longer triggers while zooming is unavailable (e.g. while a video is rotated) — each lightbox shortcut now works only when its corresponding button is visible

## [3.5.2] - 2026-07-09

### Changed

- The keyboard focus order now moves through header → folder tree → gallery → footer, instead of jumping to the footer before the gallery. The visual layout (tree and footer stacked on the left, gallery on the right) is unchanged; only the underlying HTML source order (and thus tab order) was corrected via CSS Grid

### Fixed

- Closing the lightbox (Esc, the ✕ button, or clicking the backdrop) now returns keyboard focus to the gallery item that was being viewed, instead of leaving focus nowhere

## [3.5.1] - 2026-07-09

### Fixed

- The lightbox's "Convert to..." dropdown and Download button are now hidden while showing an image diff pair, since it's ambiguous which of the two files would be converted

## [3.5.0] - 2026-07-09

### Added

- Image diff mode: open a parent folder containing exactly two subfolders whose image files share the same filename (ignoring extension), and opening a matched file in the lightbox shows both versions overlaid with a divider that follows the mouse cursor — the alphabetically-first subfolder is shown on the left. Files without a match, or matched pairs that aren't both images, fall back to the normal single-image lightbox
  - The divider stops at the image's actual edges instead of continuing into any letterboxed empty space
  - Each side shows a small badge with its file extension, positioned at that image's own corner (top-left for the left side, top-right for the right side); each badge gets sliced away by the divider the same way its image does, rather than disappearing abruptly
  - Click the comparison to lock the divider in place (it turns orange); click again to resume following the mouse. The locked position is remembered relative to the image itself, so resizing the window keeps it in place instead of drifting when the letterboxing ratio changes
- "WebP (High compression)" and "JPEG (High compression)" convert options, using a much lower quality setting (0.3 vs. the existing options' 0.92) for a substantially smaller file size — useful for making format-conversion artifacts obvious when comparing with image diff mode

## [3.4.1] - 2026-07-08

### Changed

- Video thumbnail generation (gallery grid and the "Thumbnail"/"Thumbnails" conversion) now tries a few points through the video instead of only the 10%-mark, skipping ones that look like a near-solid-color frame (fade-in/out, intro card) when a more detailed frame is available
- The "Thumbnail"/"Thumbnails" download now reuses the frame already captured for the gallery grid instead of re-decoding the video from scratch
- Hovering the selected folder in the tree now shows a distinct color (`#8AB2FF` text on `#1B375E` background) instead of the same color as a non-selected row
- The "Open Folder" button's hover background is now `#2D4EC1`, also applied while pressed (previously identical to its resting color, so hovering had no visible effect)

### Fixed

- Switching from a folder scrolled partway down to another folder with enough files to scroll no longer starts the new gallery at the previous scroll position; it now always starts at the top (grid layout only scrolled back to top on a resize-triggered relayout, never on an actual folder switch)

## [3.4.0] - 2026-07-08

### Added

- A "Thumbnail" ("Thumbnails" in the header's bulk dropdown) option in the video "Convert to..." menu: saves a JPEG snapshot taken from early in the video (10% into its duration, capped at 1 second). In the lightbox this downloads one image for the video being viewed; in the header it bundles one thumbnail per video into a zip when there's more than one

## [3.3.1] - 2026-07-08

### Fixed

- The "Convert to..." dropdown's fixed width didn't leave room for the native select arrow when its longest option (the placeholder text itself, or "PDF (combine into one)") exactly filled the box, causing the arrow to overlap the trailing text in both the header and the lightbox

## [3.3.0] - 2026-07-08

### Added

- Video conversion: "Sound" in the "Convert to..." dropdown (header bulk and lightbox single-file) extracts a video's audio track as-is, without re-encoding — the output file's actual codec depends on the source (e.g. AAC, Opus). Files with no audio track are skipped in bulk, or shown an error individually
- The lightbox's "Convert to..." now automatically shows the right options (image formats, or "Sound") for the file currently being viewed
- `title="Close"` on the Settings & Information dialog's close button

### Changed

- Accessibility: raised every font-size below 14px to 14px across the app (buttons, tree, footer, error messages, empty-state and file:// guidance text, lightbox controls, etc.), except the gallery thumbnail strip's filename/dimension text and loading/badge text, which stay as-is to fit small thumbnails
  - The Settings & Information dialog now uses larger text throughout (18px heading, 14px section labels, 16px body)
  - The gallery's format badge (HEIC/PDF/etc.) scales up to 12px once the thumbnail size slider is at or past the middle setting
  - The Download button's padding was tightened slightly to keep its height unchanged after the font-size increase

## [3.2.0] - 2026-07-07

### Added

- An "All" option in the header's "Convert subject" dropdown. Selecting it swaps "Convert to..." for a single "Export as a Zip" choice, which bundles every file currently shown in the gallery (after any filter) into one zip, unchanged — no conversion, any file type
- A note about "Export as a Zip" in the Settings & Information dialog, in its own section separate from the convertible-format listing

## [3.1.2] - 2026-07-07

### Added

- A "Convert subject" dropdown (Image / Video) before the header's "Convert to..." control, laying the groundwork for an upcoming video converter; the format list still shown today is the "Image" one, "Video" is a placeholder until that feature ships
  - The "Convert to..." dropdown's width is fixed to fit the longest option across both subjects, so it no longer resizes when switching between Image and Video
- A gear-icon "Settings & Information" button in the new footer, opening a dialog that lists the app's supported (viewable) and convertible file formats — the intended home for future settings
- A vertical divider in the header between "Open Folder" and the convert controls

### Changed

- The folder tree is now always visible; the header's show/hide toggle button has been removed
- The app name and version moved from the header into a new one-line footer beneath the folder tree, and dropped the small app icon; the title's font weight is now regular instead of bold

## [3.1.1] - 2026-07-07

### Changed

- Faster gallery thumbnails for JPEG/PNG/GIF/WebP/BMP: dimensions are now read directly from the file header, then `createImageBitmap`'s resize option decodes the image pre-scaled instead of at full resolution
- HEIC/HEIF thumbnail decoding now runs in a Web Worker instead of the main thread, so scrolling and other interactions no longer stall while thumbnails decode

### Fixed

- Switching to another folder while a large folder's thumbnails were still loading could pile up an unbounded number of concurrent decodes across folder switches, freezing the tab or crashing the browser; thumbnail loading is now capped to a few concurrent decodes and abandons stale work left over from a folder you've since navigated away from

## [3.1.0] - 2026-07-04

### Added

- A new "PDF (combine into one)" option in the header's bulk convert dropdown, alongside the existing "PDF (individual files)": converting a folder's images now lets you choose between one PDF per file (zipped) or a single multi-page PDF with one image per page
  - Requires at least 2 convertible files in the current folder; shows an inline error otherwise

## [3.0.2] - 2026-07-03

### Fixed

- The lightbox's prev/next nav buttons had a different hover color (`#3a3a3a`) than the header's icon buttons (`#6c6c6c`, e.g. tile view, slideshow); unified to match

## [3.0.1] - 2026-07-03

### Changed

- The Download button label now includes an emoji, matching the "Open Folder" button convention: 📁Download in the header (bulk), 📄Download in the lightbox (per-file)

## [3.0.0] - 2026-07-03

### Added

- Convert & save (image → WebP / PNG / JPEG / PDF), the first step toward this app also being a converter, not just a viewer
  - Per-file: a "Convert to..." select and Download button in the lightbox's bottom bar. Downloads the current file re-encoded in the chosen format, keeping the original resolution
  - Per-folder (bulk): the same controls in the toolbar, next to "Open Folder". Converts every convertible file currently shown in the gallery; a single result downloads directly, multiple results are bundled into a zip named after the current folder
  - Supported source formats for this first pass: HEIC/HEIF, JPEG, PNG, WebP, BMP, TIFF, AVIF (static images only — video, animated GIF, and APNG are not yet supported)
  - An inline error message appears next to the Download button when no format is selected, or (bulk only) when the current folder has no convertible files
  - While zoomed in the lightbox, converting saves just the zoomed-in crop at full resolution instead of the whole image

### Changed

- The header's Filter field is now narrower (was 120px, now 60px) to make room for the new bulk convert controls
- The Download buttons now use a distinct blue color scheme (background `#001C43`, border `#4D6EE1`, text `#DDDDDD`, hover background `#47638A`) instead of a transparent background, so they're actually visible
- Most component borders (buttons, selects, inputs) that used a dim gray (`#767676`) are now white for legibility; layout separator borders (toolbar bottom edge, folder tree panel edge) are unchanged
- The lightbox now traps keyboard focus while open (background content is marked `inert`), matching expected modal dialog behavior

### Fixed

- The Download buttons had no `:focus-visible` style, so the browser's default focus outline overlapped the button border; it now matches the rest of the app's focus ring style
- The lightbox prev/next nav buttons had no `:focus-visible` style either; added one with a larger `outline-offset` (4px) than usual since the buttons are large enough that a 2px offset didn't read as a clearly separated ring

## [2.4.1] - 2026-07-02

### Fixed

- Navigating to the previous/next file while zoomed (or while in zoom-selection mode) left the new file's lightbox starting in zoom-selection mode instead of a fully reset (non-zoom) state
- The prev/next nav buttons were unclickable while zoom-selection mode was active, because the zoom-selection canvas overlapped them; the canvas now leaves the nav buttons' columns uncovered so they stay clickable in every zoom state

## [2.4.0] - 2026-07-02

### Added

- Video rotate button in the lightbox: rotates the video 90° counter-clockwise per click, replacing the checkerboard button (which had no effect on opaque video)

### Changed

- Zoom and video rotation are now mutually exclusive: the zoom button is hidden while a video is rotated, and the rotate button is hidden while zoom mode is active, since combining the two would misalign the zoom selection coordinates

## [2.3.2] - 2026-06-29

### Fixed

- Lightbox images can now be viewed fullscreen by double-clicking; double-click again or Esc to exit
- Improved focus indicators and hover states for icon buttons and lightbox buttons

## [2.3.1] - 2026-06-29

### Fixed

- Tile view scroll position was reset to the top on relayout; fixed by reading scroll position before clearing the gallery
- Slider value was not applied when switching between tile and default view
- Reload button is no longer shown when a folder was opened via the file dialog (reload has no meaningful effect in this mode)

### Changed

- Folder exclusion rule expanded: all folders starting with `.` or `$` are now excluded from the tree (previously only `$RECYCLE.BIN` was excluded)

## [2.3.0] - 2026-06-29

### Added

- Tile view layout mode: images fill the viewport width in justified rows while maintaining original aspect ratios; toggle between tile and default grid view via the ◰ button in the toolbar; the size slider controls target row height in tile mode

### Changed

- Icon button `aria-label` and `title` attributes are now always identical and describe the resulting action (what clicking will do)
  - Folder tree toggle: "Hide folder tree" / "Show folder tree"
  - Checker background button: "Switch to checker background" / "Switch to default background"
  - Tile view button: "Switch to tile view" / "Switch to default view"
  - Lightbox close button: added `title="Close"`

### Removed

- HEIC and PDF status badges from the header (debug artifacts from early development, no longer needed)

## [2.2.1] - 2026-06-29

### Fixed

- Zoom, checkerboard, and loop buttons reappeared during slideshow when switching between files
- During slideshow, a video with loop enabled and `play video to end` checked would loop indefinitely and never advance to the next slide
- During slideshow, a video shorter than the slide interval with `play video to end` unchecked would freeze on the last frame until the interval expired; the slideshow now advances as soon as the video ends

## [2.2.0] - 2026-06-29

### Added

- Keyboard focus indicators for the sort dropdown and thumbnail size slider
- Folder tree rows and toggle buttons are now focusable via the Tab key
- Toggle buttons in the folder tree have `aria-expanded` to reflect open/collapse state, and `aria-describedby` to associate them with the corresponding folder name; activatable with Enter or Space
- Landmark elements: toolbar (`<header>`), folder tree (`<nav>`), gallery area (`<main>`)
- `.sr-only` headings ("Toolbar", "Folder tree", "Gallery") inside each landmark for heading-based screen reader navigation

### Changed

- Lightbox video now starts with audio on and loop on by default

## [2.1.2] - 2026-06-29

### Added

- Added a privacy note in the empty state (shown when running on a web server) clarifying that no data is sent to any server

### Fixed

- Video thumbnails incorrectly showing "Unplayable" for large video files due to a 30-second metadata load timeout; timeout removed as the `error` event already handles truly unplayable formats

## [2.1.1] - 2026-06-28

### Added

- Added version number display in the app header (muted color)

### Changed

- Consolidated two separate empty-state elements into one; local server guide section now only shown when running on `file://`
- Simplified the HTTP empty state to a single line of text
- Translated remaining Japanese UI text, `title`, and `aria-label` attributes to English

### Fixed

- Thumbnail error labels (e.g. "Unplayable", "Failed to load") now wrap to multiple lines before clipping
- `$RECYCLE.BIN` folder is now excluded from the folder tree (both drag-and-drop and folder picker)
- Lightbox image not displaying due to `width`/`height` HTML attributes overriding CSS dimensions

## [2.1.0] - 2026-06-28

### Added

- Embedded "HeV" icon as a Base64-encoded data URI favicon

### Changed

- Replaced header app icon with "HeV" icon
- Localized all UI text and aria attributes to English
- Adjusted color palette (borders, badges, scrollbars, etc.)
- Made thumbnail strip background fully opaque
- Strengthened highlight style for active checkerboard and zoom buttons
- Made image dimensions display and prev/next buttons fully opaque in lightbox
- Added margin to zoom view to avoid overlap with header and lb-info bar
- Slideshow now always starts from file `1`

## [2.0.0] - 2026-06-28

### Added

- Added video loop button (🔁), shown only when viewing a video
- Added slideshow button (▷), shown in gallery view
- Slideshow always starts from file 1 and loops
- Added interval input and `play video to end` checkbox for slideshow
- Zoom, checkerboard, and loop buttons hidden during slideshow
- `L` key toggles video loop

### Changed

- Finalized app name as "HEIC etc Viewer"; renamed file from `image-viewer.html` to `heic-etc-viewer.html`

## [1.5.0] - 2026-06-28

### Added

- Added zoom mode button (🔍) in lightbox
- Drag to select a rectangular region and expand it to fill the lightbox
- Clipping outside the selection via canvas rendering (no delay for videos)
- Checkerboard background toggle (▦ button or `C` key)

### Changed

- Zoom mode can also be toggled with the `Z` key
- `Esc` key cycles through: exit zoom → exit zoom mode → close lightbox
- Zoom view adapts to window resize
- Zoom button hidden when viewing PDFs

## [1.4.0] - 2026-06-28

### Added

- PDF support (thumbnail generated from page 1 via PDF.js; lightbox displays via iframe)
- ICO support (rendered natively by the browser; multi-size ICO files show an `ICO(Multi)` badge)
- `PDF: OK` status indicator
- New badge colors (PDF: red, ICO: green)

## [1.3.0] - 2026-06-27

### Added

- Video support (MP4, WebM, MOV)
- Video thumbnail generation via frame extraction
- `Unplayable` badge for MOV files that cannot be played
- Video player in lightbox view
- Play button (▶) overlay on video thumbnails

### Changed

- Supported file count now displayed in "N files" format

## [1.2.0] - 2026-06-27

### Added

- Added collapsible folder tree panel on the left side
- Tree nodes expand/collapse via toggle icon (▶); clicking a folder name selects it without expanding
- Root node auto-expands on load
- Added hamburger button (☰) to toggle the folder tree panel

### Removed

- Removed breadcrumb navigation (replaced by folder tree)

## [1.1.0] - 2026-06-27

### Added

- HEIC/HEIF support via libheif.js, with magic byte detection to correctly handle HEIC files that are actually JPEG
- Folder drag-and-drop support with drop overlay
- Subfolder listing with click-to-navigate and breadcrumb navigation
- `HEIC: OK` status indicator

### Changed

- `file://` protocol detection (drag-and-drop disabled with a guidance message)
- `HEIC(JPEG)` badge display

## [1.0.0] - 2026-06-25

### Added

- Initial release
- Folder selection via button (webkitdirectory)
- Support for JPEG, PNG, WebP, GIF, AVIF, SVG, BMP, and TIFF formats
- Thumbnail grid view
- Lightbox view on thumbnail click
- Keyboard navigation (`←` `→` to move between images, `Esc` to close)
- Filename filter, sort options, and thumbnail size slider
- Dark theme

---

# 更新履歴

## [3.38.3] - 2026-12-27

### 修正

- ライトボックスで前後の画像へ移った時、画像が出る前に、壊れた画像のアイコンとファイル名が画面の中央に一瞬出ていた

## [3.38.2] - 2026-12-26

### 変更

- ライトボックスの「変換...」で、画像や動画をズームしていて、選んだ形式がズームしている範囲だけを保存するものの時、ダウンロードボタンの表記を「ズーム範囲をダウンロード」にした。ボタンの横の「ズームしている範囲だけを保存」という案内は出さなくなった

## [3.38.1] - 2026-12-25

### 変更

- ライトボックスの「変換...」で、画像や動画をズームしていて、選んだ形式がズームしている範囲だけを保存するものの時、ダウンロードボタンの横に「ズームしている範囲だけを保存」と表示するようにした。ズームして保存すれば画像をトリミングできることが分かるように

## [3.38.0] - 2026-12-20

### 追加

- ギャラリーに、ファイル名一覧の表示。ヘッダーのレイアウト切り替えボタンで、通常表示・タイル表示・ファイル名一覧の順に切り替わる。ファイル名一覧は1行に1ファイルで、ファイル名の前に文字と同じ大きさのサムネイルを添える。ギャラリーの幅に収まらないファイル名は、末尾を「…」で省略する。ファイルをクリックするとライトボックスで開くのは、ほかの表示と同じ。サムネイルサイズのスライダーで、文字の大きさが変わる（12px〜20px、中央が16px）。この表示では、動画のホバー再生はしない。読み込み中のサムネイルにはスピナーを、読み込みに失敗したものや再生できないものには赤い×を出す

### 変更

- ライトボックスのスターのボタンにマウスを乗せた時、ほかのボタンと同じ灰色になるようにした。これまでは、色の変化が小さかった

### 修正

- ギャラリーで一部の画像の読み込みに失敗した時、日本語表示でもメッセージが英語になっていた

## [3.37.0] - 2026-12-06

### 追加

- ライトボックスのヘッダーに、ファイル情報のボタン（I キーでも開ける）。ファイル名・形式・画角・再生時間（動画）・ファイルサイズ・更新日時を表示する。JPEG・HEIC/HEIF・TIFF では、撮影日時・機種・レンズ・露出の設定・位置情報などの EXIF も表示する（PNG・WebP・AVIF は、EXIF がある場合のみ）。表示した内容は JSON 形式でコピーできる。再生中の動画は、ファイル情報を開いている間は一時停止し、閉じると再生を再開する。画像 Diff 表示中とスライドショー中は使えない

### 変更

- 設定ダイアログのボタンなど、ダイアログの中の灰色の文字のボタンの枠線を、ほかのボタンと同じ白にし、文字を大きく（16px）した。これまでは、枠線が薄い灰色だった

## [3.36.6] - 2026-12-05

### 修正

- ライトボックスで画像・動画を拡大した時に、表示している範囲をドラッグで動かせない問題を修正。最近の Chrome から canvas の仕様が変わったため、この問題が起きていた

## [3.36.5] - 2026-12-04

### 修正

- ギャラリーで、（スマホやカメラで）縦向きに撮った JPEG の写真を、縦長のサイズと形で表示するように。これまでは、サムネイルの下のサイズが横長の数字になり、タイル表示では横長の枠に入って写真の上下が切れていた。すでに保存してあるこうした写真のサムネイルは、横長のサイズと形のまま残る。直すには、そのギャラリーで設定タブの「このギャラリーのサムネイルを削除」を押してから、サムネイルを保存し直す

## [3.36.4] - 2026-12-01

### 変更

- 上の変換メニューの横に出るメッセージ（ギャラリーのサムネイルを保存した時のメッセージなど）を、別のウィンドウやアプリに切り替えた時にも消すように。代替テキストの生成中は、そこに出ている進捗は消さない。これまでは、別のウィンドウやアプリに切り替えても残っていた

## [3.36.3] - 2026-12-01

### 修正

- ライトボックスのショートカットキー（L・R・Z・C・1）を、Ctrl・Alt・Windows キー（Mac では Command キー）と一緒に押した時は反応しないように。これまでは、例えば Ctrl+C で文字列をコピーすると、市松模様背景も切り替わっていた

## [3.36.2] - 2026-11-30

### 変更

- 設定ダイアログのボタンなど、文字のボタンにポインターを乗せた時、ほかの灰色のボタンと同じ明るい灰色になるように。これまでは、色がほとんど変わらなかった

### 削除

- ライトボックスの動画の、中身のない字幕トラック。字幕は入っていなかった

## [3.36.1] - 2026-11-30

### 変更

- 設定タブで保存済みサムネイルを削除できた時のメッセージを、緑で表示するように。これまでは、ほかの文字と同じ色で表示していた
- 変換メニューでギャラリーのサムネイルを保存できた時のメッセージを、緑で表示するように。保存できなかったものがある時は、メッセージ全体をエラーの色で表示する。これまでは、常にエラーの色で表示していた

### 修正

- 設定タブでの保存済みサムネイルの削除に失敗した時や、削除するものがなかった時のメッセージを、エラーの色で表示するように。これまでは、ほかの文字と同じ色で表示していた

## [3.36.0] - 2026-11-30

### 追加

- 設定タブの「保存したサムネイルを削除」を押すと、設定ダイアログの上に確認ダイアログを開き、削除する件数と容量を表示するように。「削除」を押した時だけ削除する。保存済みのものがない時は、確認ダイアログを開かずに、その旨を表示する

### 変更

- 設定タブでの保存済みサムネイルの削除に失敗した時や、削除するものがなかった時のメッセージを、エラーの色で表示するように。これまでは、ほかの文字と同じ色で表示していた

## [3.35.1] - 2026-11-29

### 変更

- ギャラリーに表示中のファイルの保存済みサムネイルの削除を、設定タブの「サムネイルの自動保存」の「保存したサムネイルを削除」の隣の、「このギャラリーのサムネイルを削除」ボタンで行うように。結果はボタンの下に表示し、「現在の保存数」も更新する。これまでは、上部の変換メニューの「すべて」の「ギャラリーの保存済みサムネイルを削除」で行っていた

## [3.35.0] - 2026-11-29

### 追加

- 上部の変換メニューの「すべて」の「ギャラリーのサムネイルを保存」の次に、「ギャラリーの保存済みサムネイルを削除」を追加。ダウンロードボタンを押すと、ギャラリーに表示中のファイルの保存済みサムネイルだけを削除する。画面に表示中のサムネイルは、フォルダを開き直すまでそのまま残る。結果はダウンロードボタンの右に表示する

## [3.34.1] - 2026-11-29

### 変更

- ファイルの多いフォルダで、保存済みのサムネイルを速く表示するように。まとめて読み出し、これから作るサムネイルより先に表示する。これまでは、作るサムネイルと同じ順番待ちの列に並び、1件ずつ読み出していた

## [3.34.0] - 2026-11-29

### 追加

- 設定タブの「サムネイルの自動保存」に「保存する容量の上限」を追加。保存したサムネイルが使える容量を、1・2・4・8GBから選べる（初期値は4GB）。これまでは1GBに固定だった。上限を下げると、超えた分を、長く使っていないサムネイルからすぐに削除する

### 修正

- 「設定と情報」ダイアログを開くたびに、設定タブを先頭から表示するように。これまでは、前回スクロールした位置のままだった

## [3.33.1] - 2026-11-29

### 変更

- 2GB以上の動画の回転保存に失敗した時、その大きさの動画はブラウザでは大きすぎて回転保存できないことがある旨を表示するように。これまでは、変換に失敗したことだけを表示していた

## [3.33.0] - 2026-11-29

### 追加

- 上部の変換メニューの「すべて」の最後に「ギャラリーのサムネイルを保存」を追加。ダウンロードボタンを押すと、自動保存の設定にかかわらず、ギャラリーに表示しているサムネイルをブラウザに保存する。作成中のサムネイルは、できあがった時点で保存する。結果はダウンロードボタンの右に表示する

### 変更

- 設定タブの「サムネイルの保存」を「サムネイルの自動保存」に改名し、初期値を無効に。無効のあいだも、保存済みのサムネイルは引き続き使う

## [3.32.1] - 2026-11-29

### 変更

- 設定タブの「サムネイルの保存」を無効にしても、保存済みのサムネイルは削除するまで引き続き使うように。止まるのは、新しいサムネイルの保存だけになった。これまでは、保存済みのサムネイルも使わなかった

## [3.32.0] - 2026-11-26

### 追加

- ギャラリーのサムネイルをブラウザに保存するように。一度表示したファイルは、別のフォルダを開いた後やブラウザを開き直した後でも、すぐにサムネイルを表示する。開いたフォルダの名前、その中でのパス、ファイルサイズ、更新日時がすべて同じなら、同じファイルとみなす。HeV Sender から受け取ったファイルと、フォルダなしでドロップしたファイルは保存しない。合計1GBまで保存し、超えた場合は、長く使っていないサムネイルから削除する。設定タブの「サムネイルの保存」で、有効・無効の切り替え(初期値は有効)、現在の保存数と容量の確認、保存したサムネイルの削除ができる

## [3.31.2] - 2026-11-19

### 修正

- ライトボックスのスターボタン（☆ または ★）と、動画のズーム中に表示する再生／一時停止ボタン（▶ または ⏸）で、スクリーンリーダーがボタンの名前の前に記号も読み上げるように。これまでは名前だけを読み上げていたため、晴眼者が「白い星」のように記号でボタンを呼んだときに、どのボタンのことか伝わらないことがあった

## [3.31.1] - 2026-11-19

### 変更

- ギャラリーのヘッダーのダウンロードボタンを、フォルダのアイコンと「ダウンロード」の文字から、ダウンロードのアイコンだけのボタンに変更。マウスを重ねると「ダウンロード」のツールチップを表示し、スクリーンリーダーではこれまでどおり「ダウンロード」と読み上げる

## [3.31.0] - 2026-11-03

### 追加

- ファイルにスターを付けられるように。ライトボックス下端の左端にあるスターボタン（または S キー）で、表示中のファイルのスターを切り替える。スター付きのファイルは、ギャラリーのサムネイルの左上に★を表示する。スターは、開いたフォルダの名前とその中でのファイルのパスをもとにブラウザに保存するため、ファイルやフォルダの名前を変えたり移動したりするとスターは外れる。HeV Sender から受け取ったファイルと、フォルダなしで複数ドロップしたファイルにはスターを付けられない
- ギャラリーのヘッダーの絞り込み欄にフォーカスすると、「スター付き」の選択肢を表示するように。選ぶとスター付きのファイルだけを表示し、もう一度選ぶと解除する。ファイル名での絞り込みと同時に使え、件数表示には該当するファイル数を表示する。フォルダにスター付きのファイルが1つもない場合は、その旨を表示する

### 修正

- ギャラリーのグリッド表示のサムネイルを、スクリーンリーダーが UI の言語で読み上げるように。これまでは常に英語で読み上げていた

## [3.30.3] - 2026-10-27

### 変更

- 動画のサムネイルに、冒頭付近のフレームを使わないように。動画の長さの30%（最大1分）を飛ばし、その地点以降から取る（単色・暗すぎ／明るすぎ・のっぺりしたフレームなら、続けて40%・55%・70%の地点を試す）。冒頭のタイトル絵・クレジット・広告を避けられるため、シリーズ物の動画のフォルダが同じサムネイルで埋まらなくなる。WMV・AVIのサムネイルは従来どおり先頭3秒の中から取る。動画の変換メニューの「サムネイル」でも同じフレームを使う
- GitHub Issues へのリンクから、不要な `rel="noopener"` を削除（`target="_blank"` で開くリンクは、現在のブラウザでは既にそのように動作する）。動作に変化はなし

## [3.30.2] - 2026-10-21

### 削除

- ライトボックスの背景クリックで閉じる処理（ライトディスミス）のコードが残っていたため削除。ライトボックスはこの方法では閉じない仕様で、背景を普通にクリックしてもこの処理は動いていなかったため、普段の動作に変化はなし

## [3.30.1] - 2026-10-21

### 修正

- ズーム範囲をドラッグで選択する時、画像・動画の外でマウスを離すとライトボックスが閉じてしまう問題を修正。本来どおり、端をポイントしたものとして範囲が確定する。ズーム箇所の移動など、ライトボックス内から始めて背景の上で終えたドラッグも同様に閉じない

## [3.30.0] - 2026-10-10

### 追加

- ズーム範囲を、ドラッグだけでなくキーボードでも選択できるように。ズームモードに入ると範囲選択のエリアにフォーカスが移り、Enterで画像・動画の中央の縦横50%を選んだ状態から始まる。矢印キーで範囲を移動、Shift+矢印キーで中心を固定したまま大きさを変更でき（→↑で拡大、←↓で縮小）、どちらも5%刻み。範囲が画像・動画の端に当たった時は、大きさを保ったまま中心の方がずれる。Enterでズームし、その後は矢印キーでズーム箇所を移動できる。Escでは範囲の選択だけをやめてズームモードに残る。キーボードで選択している間はマウスでの範囲選択を受け付けず、スクリーンリーダーには範囲の位置と大きさが読み上げられる

## [3.29.0] - 2026-10-10

### 追加

- ズーム中に、拡大率はそのままでズーム箇所を移動できるように。ドラッグ（カーソルは掴む形の手になる）、クリック（その点が中心に来る）、またはTabキーでズーム表示にフォーカスしての矢印キーで操作できる。画像・動画の端より外には動かず、画像・動画（再生中・一時停止中とも）のどちらでも使える。ズーム中の変換は移動後の範囲が対象になり、表示中の代替テキストは移動前の範囲の説明になるため、移動すると消える

## [3.28.0] - 2026-10-10

### 追加

- 動画のズーム中に、ライトボックス下端のバーの中央に再生操作バー（再生／一時停止・シークバー・再生時間／全体の長さ）を表示するように。ズーム中は動画そのもののコントロールが隠れるため。シークバーでは←→キーで5秒ずつ移動でき、Escキーでのズーム解除もそのまま使える

### 削除

- ライトボックス下端のキーボードショートカットのヒント表示（ショートカット自体は変わらず、ガイドに記載）

## [3.27.1] - 2026-10-05

### 変更

- 文字コード宣言を `<meta charset="UTF-8">` から、HTML Standard（§4.2.5 The meta element）の例にならった小文字の `<meta charset="utf-8">` に変更（動作に変化はなし）

## [3.27.0] - 2026-09-03

### 追加

- AVI動画に対応。WMVと全く同じ扱い：AVI(RIFF)コンテナは中身のコーデックによらずどのブラウザもデモルチプレクスできないため、ライトボックスで「変換して再生する」を押した時だけ、共有のffmpeg.wasmエンジンでMP4に変換する。ギャラリーのサムネイルも同じ方式(先頭部分だけをMP4化してフレーム抽出)。WMVと同様、変換後もスライドショー・ホバー再生・変換メニューの対象外

## [3.26.0] - 2026-09-03

### 追加

- M4V動画に対応。M4Vは実体がほぼMP4のコンテナのため、変換処理なしで普通の動画として扱う(サムネイル生成・ホバー再生・スライドショー・Sound/Thumbnail/Rotate変換メニューがすべて有効)。ギャラリーバッジは常に「M4V(MP4)」と表示してどう扱われているかを示す。DRM保護等で実際にはデコードできないファイルは、他の再生不可な動画形式と同じ「このブラウザで再生不可」バッジにフォールバックし、バッジ・ZIPエクスポートともに「M4V(MP4)」ではなく元の拡張子のままにする

## [3.25.1] - 2026-08-23

### 修正

- 読み込みに時間がかかるフォルダ(フォルダを開く・ドラッグ＆ドロップ・ブックマーク)を開いている間、それまで見ていたフォルダの操作(ライトボックスを開く等)がブロックされない作りだったため、読み込み完了後もライトボックスが古いフォルダのファイルを表示したまま残ってしまい、背後のギャラリーだけ新フォルダの内容に差し替わってしまう問題を修正。新フォルダの読み込みが完了した時点で、開いていればライトボックスを自動的に閉じるようにした

## [3.25.0] - 2026-08-22

### 追加

- MKV動画に対応。ライトボックスで開くとバックグラウンドで自動的にMP4へ変換する。対応コーデックならコンテナの詰め替えだけで済みほぼ一瞬で終わり、非対応の場合は再エンコードにフォールバックして、時間がかかる時だけ進捗バーと中止ボタンを表示する。ギャラリーのサムネイルは元ファイルから、変換を経ずに直接生成する。再エンコードが必要と判明したファイル、またはブラウザが全くデコードできないコーデック(例: 古いMPEG-4 Part 2の「mp4v」)のファイルはバッジで示され、後者は他の動画形式と同じ「このブラウザで再生不可」バッジになり、ライトボックスでも失敗すると分かっている変換は試みず同じメッセージを表示する。変換済みのMKVはバッジに「MKV(MP4)」と表示され、そのセッション中はスライドショー・ホバー再生・音声/サムネイル/回転の変換メニューも含め、普通の動画ファイルと全く同じように扱われる

### 変更

- ライトボックスの回転ボタン(`R`)が、反時計回りではなく時計回りに90度回転するようになった

### 修正

- 「ZIPでエクスポート」(変換対象「すべて」)で、実体が名前と食い違うファイル(実体がJPEG/PNG/GIFだったHEIC、このセッション中にMP4へ変換済みのMKV)が、元の拡張子のままではなく実体に合わせた拡張子で入るようになった

## [3.24.1] - 2026-08-22

### 変更

- ギャラリーサムネイルのバッジの配色を変更。動画は緑に(ICO用だった色を転用。ICOは通常画像と同じ既定のバッジ見た目になったため空いた)、「このブラウザで再生不可」は赤(従来PDFと共用で紛らわしかった)からオレンジに。再生前に変換が必要な動画(現状WMVのみ)のバッジは、通常の動画バッジと区別するため文字色を黒にした

### 修正

- ギャラリーサムネイルのバッジ(角に出るファイル種別ラベル)の文字色が半透明の白になっており、色付きバッジ(HEIC・動画・PDF・「このブラウザで再生不可」)すべてで実効コントラスト比が基準を下回っていた問題を修正。文字を完全に不透明にした

## [3.24.0] - 2026-08-22

### 追加

- ライトボックスの動画変換メニューに「回転」を追加(時計回りに90度・180度・反時計回りに90度)。コンテナの回転メタデータを書き換えるだけで映像自体は再エンコードしないため、ほぼ一瞬で完了する。出力は元と同じコンテナ形式(MP4/MOV/WebM)を維持する。実際の再生ソフト(メディアプレイヤー・映画＆テレビ・フォト・VLC・ACDSee)でメタデータが正しく反映されることを確認済み

## [3.23.5] - 2026-08-19

### 変更

- ブックマークアイコンの切り込みを深くし、サイズも14×14pxから18×18pxに拡大。ブックマークの形として認識しやすくした

## [3.23.4] - 2026-08-19

### 変更

- ツリーとギャラリーのスクロールバーの色を、暗いネイビーからアプリのアクセントカラー（青）に変更。ホバー時は明るい色になる

## [3.23.3] - 2026-08-18

### 修正

- ドラッグ＆ドロップでフォルダを開いた時、サブフォルダが実際には無いディレクトリまで、開いてみるまで「展開可能」に見えていた問題を修正。ブックマークから開く時と同様、ドラッグ＆ドロップでもあらかじめ全階層を読んでからツリーを表示するようにし、展開マークが最初から正確になるようにした

## [3.23.2] - 2026-08-18

### 修正

- ブックマークからフォルダを開いた時、サブフォルダが実際には無いディレクトリまで、開いてみるまで「展開可能」に見えていた問題を修正。ブックマークから開く時はあらかじめ全階層を読んでからツリーを表示するようにし、展開マークが最初から正確になるようにした

## [3.23.1] - 2026-08-18

### 変更

- ブックマークのトグルボタンのアイコンを「▼」からブックマーク形のアイコンに変更。

## [3.23.0] - 2026-08-18

### 追加

- 「フォルダを開く」の右に「▼」ブックマーク機能を追加。よく使うフォルダを登録しておき、あとで辿り直さずに開き直せる。追加時はOSのネイティブなフォルダ選択ダイアログが開き、次回以降は簡単な許可確認だけで開ける。File System Access APIを利用しているため、Chromium系ブラウザ(Chrome、Edgeなど)でのみ利用可能。非対応ブラウザでもボタン自体は表示したままで、追加しようとした際に案内を表示する

### 修正

- アイコンボタン(リロード・スライドショー・レイアウト切替・ブックマークの▼・ダイアログの閉じるボタン、ライトボックスのズーム・回転・市松・原寸表示・ループ・閉じるの各ボタン)の背景色がtransparentで、コントラスト比が背後の要素に依存していた問題を修正。ボタン自体に不透過の背景色を持たせた
- 「フォルダを開く」ボタンの境界線がtransparentで、塗り色とトップバー背景とのコントラストだけに依存していた問題を修正。ボタン自体に境界線の色を持たせた

## [3.22.2] - 2026-08-17

### 修正

- ライトボックスに表示されるWMVの長さが、大きなファイルでは実際よりはるかに短く表示されていた問題を修正(59分の動画が「1分39秒」と表示されていた)。サムネイル作成時はファイルの先頭32MBだけを変換エンジンに渡しているため、ffmpegがその断片から長さを推定していた。実際の長さは先頭数KBのASFヘッダーに書かれているので、そこから直接読むようにした
- 1時間以上の長さが分表記(「60分13秒」)になっていたので時間表記にした。あわせて0になる単位は書かないようにした(「1時間0分」ではなく「1時間13秒」)

## [3.22.1] - 2026-08-16

### 追加

- サムネイルの読み込み中、スピナーの隣に「サムネイル読込中…」と表示するように。時間のかかる形式(HEIC・TIFF・WMV)で何も起きていないように見えることがなくなる。サムネイルサイズが最小のときはスピナーのみとし、「読込失敗」などの結果表示はサイズによらず常に表示する。WMVの初回は、その前に変換エンジンのダウンロードと起動も別の段階として表示する

### 修正

- WMVのサムネイルがほとんど生成されなかった問題を修正。ffmpegに1フレームだけ出力させる指定(`-frames:v 1`)は、多くのファイルで戻ってこなくなる(デコード自体は正常で、「1フレーム出したら即終了」する処理が返らない)。先頭の数秒をMP4に変換し(ライトボックスの変換と同じ経路。こちらは常に成功していた)、そのMP4から通常の動画サムネイル生成でフレームを取り出す方式に変更した。冒頭の暗転を避ける既存の処理もWMVに適用される
- 変換・抽出のあと、次の処理が「memory access out of bounds」で落ちることがあった問題を修正。ffmpegは1回実行するとランタイムが終了するため、処理ごとにインスタンスを作り直して使い終わったら破棄するようにした(変換エンジン本体31MBの取得は初回の1度だけ)
- 大きなWMVのサムネイルが、ファイル全体を変換エンジンへ渡す時間だけ待たされていた(1GBで約30秒)問題を修正。必要なのは冒頭の数秒だけなので、先頭32MBのみを渡すようにして数秒で表示されるようにした
- サムネイルの読み込み中に表示する文字が、状態を伝えるには暗すぎた(約5.1:1)ため明るく変更(約7:1)
- ギャラリーのサムネイルに付くWMVバッジの色が2種類になっていた問題を修正。サムネイル生成の順番待ちの間はグレーで、生成が始まるとオレンジに変わっていた。他の動画形式と同じく、最初からオレンジで表示する

## [3.22.0] - 2026-08-16

### 追加

- WMV形式に対応。WMV(ASF + WMV3/VC-1)はどのブラウザもデコードできないため、CDNから読み込んだ ffmpeg.wasm がブラウザ内でデコードする(どこにもアップロードされない)。サムネイルは1フレームを取り出して生成し、ライトボックスではそのまま再生せず、動画の長さを示したパネルの「変換して再生する」ボタンから、ファイル全体をMP4に変換して再生する。変換エンジンは約31MBあり、最初にWMVを扱うときに読み込む。変換には動画の長さと同程度の時間がかかり(1080pの実測で再生時間の0.7倍)、進捗バー・残り時間の目安・中止ボタンを表示する。変換した動画はそのセッション中は保持されるので、開き直せばすぐ再生できる。スライドショー・ホバー再生・変換保存の対象外

### 修正

- スライドショー中に前後のファイルへ移動すると、スライドショーの対象外のファイル(PDF、および今回対応したWMV)が表示されてしまう問題を修正。自動で進むときは元から飛ばしていたが、手動の移動でも飛ばすようにした。ヘッダーの件数表示も、ギャラリー全体の件数ではなくスライドショー対象の中での位置を示すように

## [3.21.2] - 2026-08-08

### 修正

- ドラッグによるズームの範囲選択で、上下方向も左右方向と同様にクランプされるように修正。画像・動画の上端・下端を越えてドラッグしても、その端をポイントしたものとして扱う。従来はドラッグの追跡が選択用canvas（ライトボックスのヘッダーと情報バーを避けて配置されている）の内側でしか行われず、メディアの上下へはみ出した選択が反映されないうえ、その位置でボタンを離すと選択そのものが破棄されていた。左右のナビゲーションボタンの上へはみ出した場合も同様に扱われる

## [3.21.1] - 2026-08-06

### 修正

- 動画サムネイルのホバー再生中、ファイル名の帯が再生中の動画に隠れていた問題を修正。帯そのものにマウスカーソルが重なっている間は帯が前面に出るため、再生を止めずにファイル名を読める（カーソルがサムネイルの他の位置にある間は、従来どおり動画がすべて見える）

## [3.21.0] - 2026-08-05

### 追加

- 動画サムネイルのホバー再生：動画のサムネイルにマウスカーソル（またはキーボードフォーカス）がある間、そのサムネイルのサイズのまま無音でループ再生し、離れるとすぐ停止する。サムネイル上をマウスが通過しただけでは再生しないよう少し待ってから開始し、同時に再生されるのは1つだけ
- 設定タブに「動画サムネのホバー再生」の有効・無効切り替えを追加。初期値はOSのモーション低減設定に従う（低減が有効なら無効、それ以外は有効）

## [3.20.0] - 2026-07-26

### 修正

- TIFFファイルが実際に表示されるように修正。TIFFはv1.0から対応形式として掲げていたが、表示はブラウザのネイティブデコーダー頼みで、Chromeはこれを搭載していない（主要ブラウザでTIFFを表示できるのはSafariのみ）ため、実際にはすべてのTIFFが読込失敗になっていた。UTIF.js（CDNから読み込み）によるWeb Worker上のデコードに切り替え、サムネイル・ライトボックス・変換のすべてで表示・処理できるように。変換時は劣化なしでデコードし、表示時はアルファチャンネル付きTIFFの透過も保持する。一般的な圧縮（無圧縮・LZW・PackBits）とマルチページTIFF（最大ページを表示）に対応
- ZIPでエクスポートの「エクスポートに含めるファイルにチェックがありません」エラーが、どれか1つチェックを入れ直した時点（または「全選択」押下時）で消えるように修正。従来は対象・形式・フォルダを変えるまで表示されたままだった

## [3.19.0] - 2026-07-26

### 追加

- 「ZIPでエクスポート」にファイル選択機能を追加：この形式を選んでいる間、ギャラリーの各サムネ左上にチェックボックスが表示される(デフォルトは全部ON)。不要なファイルのチェックを外してダウンロードすると、チェックされたファイルだけがZIPにまとめられる。形式を選び直した時と別フォルダへ移動した時は全選択に戻る
- ZIPでエクスポート選択中、ダウンロードボタンの右に「全選択」「全解除」のテキストボタンを表示。表示中(絞り込み後)のファイルのチェックを一括で切り替えられ、多数の中から少数だけ選びたい時に便利

## [3.18.1] - 2026-07-23

### 変更

- ライトボックスの変換メニュー「PDF(ページごと)」の日本語ラベルを「PDF(ページごとに)」に変更。「ごと」が「ページを丸ごと」の意味に誤読されうるため（英語ラベルは変更なし）

## [3.18.0] - 2026-07-21

### 追加

- `.jfif` 拡張子に対応。JFIFは実体がJPEGなので、`.jpg` / `.jpeg` と同様に閲覧・変換・代替テキスト生成ができる

### 変更

- 変換プレビュー(WebP/JPEG)がズーム確定に追従するように：ズーム確定中にプレビューすると、ズーム範囲同士（元画像と変換後）を比較し、プレビューを終了するとズーム表示に戻る。従来はプレビュー開始でズームが解除され、常に全体が比較対象だった

## [3.17.2] - 2026-07-21

### 修正

- ライトボックスのズーム中（十字ビームでの選択中・ズーム確定後のいずれも）、単品コンバートのドロップダウンがズーム表示に覆われて項目をクリックできなかった問題を修正。コンバートメニューがズーム表示より前面に重なるようにし、ズーム中でも変換できるようにした
- ライトボックスでズームを確定しているとき、代替テキストの生成と動画サムネイルの書き出しが、ズーム範囲を対象にするように（従来は常に全体が対象だった）。ズーム範囲を保存する変換の挙動に合わせた

## [3.17.1] - 2026-07-19

### 修正

- 変換プレビュー(JPEG/WebPの比較表示)中にEscを押すとライトボックスごと閉じてしまっていた問題を修正。ズーム解除と同様に、まずプレビューだけを終了して元画像の表示に戻るように

## [3.17.0] - 2026-07-18

### 追加

- 一括の代替テキストエクスポート実行中、進捗表示の隣に「(中止)」ボタンを表示するように：大量の画像では生成に長時間かかるため、中止すると処理中の画像の完了を待って停止し、その時点までに生成した分のJSONがダウンロードされる。1件も生成されていない場合はダウンロードなしで終了する

## [3.16.0] - 2026-07-18

### 追加

- AI代替テキストの生成言語を、UIの言語とは独立して設定できるように：設定タブに「代替テキストの言語」セレクトを新設(日本語・英語・中国語・韓国語・フランス語・ドイツ語・スペイン語)。未選択(プレースホルダー「言語を選択」)の間はブラウザの言語設定に連動し、日本語なら日本語・それ以外は英語で生成される。従来は生成言語がアプリのUI言語設定に連動していた

### 変更

- 設定タブの「言語」セクション名を、新設の代替テキスト言語設定と区別するため「UIの言語」に変更

## [3.15.0] - 2026-07-18

### 追加

- 新しい連携Chrome拡張 [HeV Sender](chrome-extension/README.md)（v1.0.0）からのファイル受信に対応：拡張が表示中のページから収集した画像・動画・PDFを、viewerで開けるように。受信は postMessage 方式で、viewerを開いたウィンドウからのメッセージのみを受け付け、受信ファイルは送出元サイト名のフォルダとして表示される

## [3.14.0] - 2026-07-18

### 追加

- 設定タブに「キーボードショートカット」セクションを追加：ライトボックスの1文字キーショートカット(Z・R・C・1・L)を無効化できるように(デフォルトは有効)。1文字キーの捕捉はマウス中心の利用では便利な一方、スクリーンリーダーなど支援技術のキー操作を奪ってしまうため、オフにする手段を用意した(WCAG 2.1.4)。矢印キーとEscは常に有効で、ライトボックス下端のキーヒントも設定に追従し、選択はセッションをまたいで保存される

## [3.13.1] - 2026-07-18

### 修正

- 静止画で市松模様をOnにしたまま動画へ移動すると、市松模様がOnのまま残るのにOffにできなかった問題を修正：過去に「動画では意味がない」としてヘッダーから市松模様ボタンを外していたことが原因(On/Off状態は前後移動で維持されるため)。この判断を撤回し、動画でもボタンを表示するように(回転と原寸表示の間、ヒントのCショートカットも復活)。全体的に暗めの演出の動画などでは画角の範囲が背景と見分けにくく、市松模様背景が動画のチェック作業に役立つ

## [3.13.0] - 2026-07-18

### 変更

- ライトボックスの動画の挙動を静止画と統一：デフォルトで「できるだけ大きく」表示し(小さい動画も余白いっぱいまで拡大)、原寸表示ボタン「👁」(ショートカット: 1)が動画でも使えるように。ライトボックスに収まらない動画はスクロールして原寸のまま全体を確認でき、スクロール領域のキーボードフォーカスも静止画と同様
- 各機能との組み合わせも静止画と同じ：ズームモード・回転・スライドショーとは相互排他で、原寸表示のON状態は←→でのファイル移動(画像⇄動画をまたいでも)で維持され、ライトボックスを閉じるとリセットされる

## [3.12.0] - 2026-07-17

### 追加

- ライトボックスのヘッダー(市松模様ボタンと閉じるボタンの間)に原寸表示(等倍)ボタン「👁」を追加(ショートカット: 1)。押すと画像を原寸で表示し、もう一度押すとデフォルトの全体表示に戻る。拡大するとぼやける小さな画像・イラストや、ICOファイルなど実寸そのものを確認したい用途向け。ライトボックスに収まらない画像はスクロールして原寸のまま全体を確認できる(初期位置は画像の中央)。スクロール領域はキーボードでもフォーカスでき、矢印キーでスクロール可能
- 原寸表示のON状態は←→でのファイル移動でも維持され、ライトボックスを閉じるとリセットされる。ズームモード・回転・スライドショーとは相互排他で、いずれかを開始すると原寸表示は解除される(原寸表示をONにすると回転はリセットされる)

### 変更

- 静止画のデフォルト表示を「できるだけ大きく」に変更：ライトボックスより小さい画像も余白いっぱいまで拡大して表示する(プレビュー・Diff比較表示と同じ考え方)。大きい画像は従来通り収まるように縮小
- ライトボックス下端のキー操作ヒントを右寄せに変更し、左側の変換UIと重なりにくくした

## [3.11.0] - 2026-07-17

### 変更

- ライトボックスの形式メニューを、標準の `<select>` から WAI-ARIA APG の Menu Button パターンによるカスタムメニューに変更：プレビュー可能な非可逆形式(WebP/JPEG、通常・高圧縮)には「▸」が付き、ホバー(または→キー)でサブメニュー「プレビュー」が開く。「プレビュー」を選ぶと即プレビューが実行され、閉じたメニューには「WebP(高圧縮) プレビュー」のように表示される。形式そのものを押せばプレビューせずに選択のみ
- これに伴い、独立したプレビューボタンは廃止：どの形式がプレビュー可能かが選ぶ前から分かり、非可逆形式を選んでもダウンロードボタンの位置が動かなくなった
- キーボード操作はAPGのメニューパターンに準拠：↑↓で移動(ループあり)、→でサブメニューを開く、←で親項目へ戻る、Home/Endで先頭・末尾、Enter/Spaceで決定、Escでメニューを閉じる(メニュー操作中の矢印キー・Escはライトボックスのファイル移動・クローズに漏れない)。前後のファイルへ移動すると「プレビュー」選択状態は形式選択に戻る
- 画像Diff・プレビューの比較ボックスからツールチップ(`title`)を撤廃：境界線がマウスに追従する間ツールチップが表示されっぱなしになる、ブラウザの描画不具合を回避するため

## [3.10.0] - 2026-07-17

### 追加

- ライトボックスに変換プレビューを追加：非可逆形式(WebP・WebP高圧縮・JPEG・JPEG高圧縮)を選ぶとダウンロードボタンの隣に「プレビュー」ボタンが表示される。押すとメモリ内で変換し、画像Diffモードの比較表示(マウス追従の境界線・クリックでロック)で元画像と変換後を重ねて確認できる。バッジには両側の形式名とファイルサイズを表示(例:「元画像 1.8 MB」⇄「WebP(高圧縮) 240 KB」)。もう一度プレビューを押す・形式を変える・前後移動すると通常表示に戻る
- プレビュー表示中に同じファイル・同じ形式でダウンロードした場合は、エンコード済みの結果を再利用する(二重に変換しない)
- ライトボックスでPDFを表示中は、変換メニューに「PDF(ページごと)」が表示されるように。1ページずつのPDFに分割してzipでダウンロードできる(1ページのPDFはそのまま1ファイルで保存)。ページは pdf-lib でそのまま取り出すため再レンダリングによる劣化はない

### 変更

- ヘッダー・ライトボックスの変換エラーメッセージを、形式(または変換対象)プルダウンの再操作で消すように変更。古いエラーが最新の操作の結果と紛らわしく残り続けないように
- 「設定と情報」ダイアログの可読性を改善：セクション見出し(と「言語」のlegend)を薄いグレーからテキスト色＋左のアクセントバー付きに変更し、タブのラベルは常にテキスト色・選択中のタブは太字で表示するように。見出しとタブのフォントサイズを16px(日本語の最小サイズ)に修正。ガイドの変換・キーボード操作セクションは「画像 — …」のような段落内ラベルをやめて小見出し(h4)構造に変更(画像/動画/PDF、フォルダツリー/ギャラリー/ライトボックス)。ガイドの長文に合わせてダイアログの最大幅を480pxから600pxに拡大

### 修正

- 拡張子が `.heic` で実体が別形式のファイル(HEIC(JPEG)等)の変換・プレビューが必ず失敗していた問題を修正：表示側は実体判定していたのに、変換側は拡張子でデコーダーを選んでいた。両者とも同じ実体判定を使うように

## [3.9.1] - 2026-07-17

### 変更

- 動画サムネイルは動画の先頭付近(約0.1秒)のフレームを最優先で使うように変更。ギャラリーの見た目がエクスプローラー等のファイル一覧と概ね揃うように。先頭フレームが代表フレームとして不適切な場合(ほぼ単色・露出不足/白飛び・ベタ塗りのタイトルカード等)は、10%地点→さらに奥の位置へフォールバックする。判定は輝度の分散・平均輝度・局所コントラストの3条件に強化(しきい値は実際の問題サンプルの実測値で較正。ノイズ入りのほぼ真っ黒なフレームや、グラデーション付きベタカードが「内容あり」と誤判定されるのを防ぐ)

### 修正

- 内容のある動画なのにサムネイルが真っ黒になることがある問題を修正：`seeked` 発火直後・フレームの実提示前にキャプチャしていたのが原因(大きいファイルへのコールドシークで顕著)。`requestVideoFrameCallback` でフレーム提示を待ってからキャプチャするように
- v3.4.0 仕様の「10%地点・上限1秒」のキャップが、v3.4.1 の複数候補化の際に意図せず失われていたのを復元

## [3.9.0] - 2026-07-16

### 追加

- Chrome内蔵のオンデバイスAI(Gemini Nano、Chrome 148以降)による代替テキスト生成機能を追加。サーバーには何も送信されず、HEIC etc Viewer のローカル完結ポリシーのまま利用できる。対象はJPEG・PNG・WebP・GIF・SVG・AVIF(`<img>` で使える形式)で、生成言語はUIの表示言語に連動。アニメーションGIFは先頭フレームから生成し、SVGはラスタライズしてモデルに渡す
  - 一括: 変換対象「すべて」に「代替テキストをエクスポート(AI)」を追加。ギャラリー内の対象画像すべての代替テキストを生成し(n / m の進捗表示つき)、ファイル名と代替テキストを対にしたJSONを表示順どおりにダウンロードする。生成に失敗したファイルはスキップして件数を報告
  - 個別: ライトボックスの「Convert to...」に「代替テキスト」を追加。選択中はダウンロードボタンが「✨生成」に変わり、結果はファイル保存ではなくライトボックス内に表示され、コピーボタンでクリップボードへコピーできる
  - 非対応環境でも選択肢は表示し、実行時に必要要件(Chrome 148以降・空きストレージ22GB以上・VRAM 4GB超・RAM 16GB以上)を案内。初回実行時はAIモデルのダウンロード進捗を表示
  - ダイアログのガイドタブに「代替テキスト生成(AI)」セクションを追加
- 「すべて」の選択肢が2つになったため、形式プルダウンが他の変換対象と同様「Convert to...」プレースホルダーから始まるように変更

### 変更

- ヘッダー部・ライトボックス下端のエラー/完了メッセージ(新設の「コピーしました」を含む)に不透過の座布団を敷き、他のテキストや画像の上に表示されても読めるように変更
- ライトボックスの「Convert to...」メニューは、ライトボックスを閉じたら選択を忘れてプレースホルダーに戻るように変更(ファイル間の前後移動では引き続き維持される)

### 修正

- ヘッダーのダウンロードボタンおよびライトボックスのダウンロード/生成/コピーボタンの背景が透明・ボーダーが半透過で、下地次第でコントラスト比を確保できなかった問題を修正(不透過の配色に変更)
- ライトボックスの「This video has no audio track」と一部の「Conversion failed」エラーメッセージが英語のまま埋め込まれていて翻訳されなかった問題を修正

## [3.8.0] - 2026-07-16

### 追加

- ライトボックスの回転ボタン(↶)と `R` ショートカットが、動画だけでなく静止画にも対応。1回押すごとに反時計回りに90度回転し、正体に戻ると回転状態が解除される。ズームモード中は回転不可(回転中はズームボタンが隠れるのも動画と同様)、前後移動やクローズで回転はリセットされ、PDF・画像Diff表示は対象外。静止画のヒント行の `Z: ズーム` の次に `R: 回転` を追加

### 修正

- 画像Diffペアの表示中にスライドショーを停止すると、(Diff表示では使えない)ズームボタンが再表示されてしまう問題を修正
- 縦長ウィンドウでは、回転中のメディアが CSS の `max-width: 100%` 制限で歪む可能性があった問題を修正(回転中は制限を解除)

## [3.7.1] - 2026-07-12

### 変更

- ドラッグ＆ドロップ時のオーバーレイ背景の不透明度を大幅に引き上げ(ほぼ透明なアクセント色 → 暗色の80%)、「ここにドロップ」の文言とフォルダアイコンも大幅に拡大(14px/18px → 32px/64px)。背後のギャラリー内容に関わらずはっきり読めるように

### 修正

- ページ先頭に視覚的に非表示の `h1`(HEIC etc Viewer)を追加。従来はセクション見出しの `h2` だけで `h1` が存在しなかった

## [3.7.0] - 2026-07-12

### 追加

- UI表示言語の英語・日本語切り替え：「設定と情報」ダイアログに「言語」設定を追加し、選択は localStorage に保存。初回はブラウザの言語設定に従い、`<html lang>` も選択言語に連動するように（従来はUIが英語なのに `ja` に固定されていた）
- 「設定と情報」ダイアログを3タブ構成に変更 — 設定(言語)・ガイド(従来のダイアログ内容)・アバウト(ライセンス・著作権表記・GitHub Issues へのリンク)。WAI-ARIA APG の Tabs パターンに準拠。開くたびに必ず設定タブから始まり、高さはビューポートの60%固定・天地中央表示(タブを切り替えてもダイアログの大きさや位置が変わらない)

### 変更

- ライトボックスの `Esc` ヒントを実際の動作に合わせて変更：通常時は「閉じる / ズーム解除・終了」、スライドショー中は「スライドショー終了」、PDF・画像Diff表示時は「閉じる」のみ
- ヒント行の間隔に全角空白を使うのをやめ、CSSでレイアウトするように変更(フォントに依存せず一貫した表示になる)
- 初期画面の文言を「フォルダをドラッグ」から「フォルダをドラッグ＆ドロップ」に変更
- ライトボックスのアクセシブルネームを「Media viewer」から「Lightbox」に変更
- ファイル名絞り込み欄の横幅を拡大(日本語プレースホルダーが収まるように)

### 削除

- ソートの「Size」オプションを削除：ドラッグ＆ドロップで開いたフォルダではファイルサイズが取得できず実質機能していなかった上、サイズ順のニーズが薄いため
- PDF表示中の市松模様背景切り替え(ボタン・`C` ショートカット)を削除。iframe表示のため効果がなかった

### 修正

- スライドショーボタンの `aria-label` が、スライドショーの開始・停止時に `title` と一緒に切り替わるように修正(「Start slideshow」のまま固定されていた)
- ズームボタンの `aria-label` が3つの状態(ズーム / ズームモード終了 / ズーム解除)に追従するように修正(「Zoom mode」のまま固定されていた)

## [3.6.0] - 2026-07-11

### 追加

- フォルダツリーに、WAI-ARIA APG の treeview パターンをベースにしたキーボード操作を追加：`↑` `↓` で表示中のフォルダ間を移動、`→` で閉じたフォルダを展開、`←` で開いたフォルダを折りたたみ、`Home`/`End` で先頭・末尾へ移動、文字キーで頭文字が一致する次のフォルダへジャンプ
- 選択済みのフォルダ上でもう一度 `Enter` または `Space` を押すか、選択済みのフォルダ上で展開するものがない状態で `→` を押すと、ギャラリーへキーボードフォーカスが移動（先頭アイテムへ。対応ファイルが0件の時は案内メッセージへ）。ギャラリー内の任意の位置で `←` を押すと、ツリーの選択中フォルダへフォーカスが戻る
- ライトボックスに `R` キーのショートカットを追加。↶ボタンと同じく動画を左に90°回転する（動画のみ）
- 「Settings & Information」ダイアログに「Keyboard operation」セクションを追加し、フォルダツリー・ギャラリー・ライトボックスのキーボード操作を記載（従来はライトボックス下端のヒント行しかキーボード操作の説明がなく、スクリーンリーダーからは読み取れなかった）

### 変更

- フォルダツリー全体を1つのタブストップに変更（roving tabindex）。`Tab` でツリーに入ると選択中のフォルダにフォーカスが乗り、もう一度 `Tab` でギャラリーへ抜ける（従来はすべてのフォルダ行と開閉三角が個別のタブストップになっていた）
- ツリーのマークアップを `<ul role="tree">` / `<li role="treeitem">` / `<ul role="group">` のセマンティックな階層構造に再構築し、`aria-level`・`aria-setsize`・`aria-posinset`・`aria-expanded`・`aria-selected` を付与。スクリーンリーダーがフォルダの階層・位置・状態を正しく読み上げられるように
- 開閉用の三角記号（▶）はポインタ専用の操作に変更し、支援技術からは非表示に。キーボードではフォルダ自体への矢印キー操作で開閉する
- ライトボックス下端の操作ヒント行を、表示中のファイル種別に合わせて切り替えるように変更（動画：`Z`/`R`/`L`、画像：`Z`/`C`、PDF：`C`。スライドショー中は `← →` と `Esc` のみ）

### 修正

- 画像・PDF表示中に `L`（ループ）ショートカットが見えないままループ状態を切り替えてしまう問題、動画表示中に `C`（市松背景）ショートカットが効いてしまう問題、ズームできない状態（動画の回転中など）でも `Z`（ズーム）ショートカットが反応してしまう問題を修正。ライトボックスの各ショートカットは、対応するボタンが表示されている時のみ動作するように

## [3.5.2] - 2026-07-09

### 変更

- キーボードフォーカスの移動順を、header→フォルダツリー→ギャラリー→footerに修正（従来はギャラリーより先にfooterに来てしまっていた）。見た目のレイアウト（左にツリー+footerが縦並び、右にギャラリー）は変えず、HTMLのソース順序（＝タブ移動順）をCSS Gridで修正

### 修正

- ライトボックスを閉じる（Esc・✕ボタン・背景クリックのいずれでも）と、それまで見ていたギャラリーのアイテムにキーボードフォーカスが戻るように修正（従来はフォーカスがどこにも残っていなかった）

## [3.5.1] - 2026-07-09

### 修正

- 画像Diffモードで比較表示中は、ライトボックスの「Convert to...」プルダウンとDownloadボタンを非表示にするように修正。2つのファイルのどちらを変換対象にするか判断できないため

## [3.5.0] - 2026-07-09

### 追加

- 画像Diffモードを追加。直下のサブフォルダがちょうど2つあり、その中の画像ファイルが拡張子違いで同じファイル名（ベースネーム）を持つ場合、ライトボックスでその2枚を重ねて表示し、マウスカーソルの位置に追従する境界線で比較できるように。左側にはフォルダ名がアルファベット順で先に来る方を表示。対になるファイルが無い場合や、ペアが画像同士でない場合は通常の単体ライトボックス表示にフォールバック
  - 境界線は、レターボックスの余白部分ではなく画像の実際の端で止まるように
  - 両サイドに拡張子を示す小さいバッジを表示。その画像自身の角（左側は左上、右側は右上）に位置を合わせ、画像本体と同じように境界線によって少しずつ断ち切られていく（唐突に消えたりはしない）
  - クリックすると境界線をその位置で固定（オレンジ色に変化）、再度クリックでマウス追従を再開。固定位置は画像自体を基準に覚えておくため、ウィンドウのリサイズでレターボックスの比率が変わっても位置がズレない
- 変換の選択肢に「WebP (High compression)」「JPEG (High compression)」を追加。既存の選択肢（quality 0.92）よりかなり低いquality 0.3を使い、ファイルサイズを大幅に削減。画像Diffモードで見比べた時に変換による劣化が分かりやすくなる

## [3.4.1] - 2026-07-08

### 変更

- 動画のサムネイル生成（ギャラリー一覧・「Thumbnail」/「Thumbnails」変換の両方）を、再生時間10%地点だけでなく数地点を試すように変更。より内容の分かる地点があれば、ほぼ単色（フェードイン/アウト、イントロ画面など）のフレームを避けて選ぶ
- 「Thumbnail」/「Thumbnails」のダウンロードは、ギャラリー表示用に生成済みのフレームを再利用するように変更（動画の再デコードなし）
- ツリーで選択済みのフォルダにカーソルを重ねた時の色を、非選択行と同じ色ではなく専用の配色（背景`#1B375E`、文字`#8AB2FF`）に変更
- 「Open Folder」ボタンのhover時の背景色を`#2D4EC1`に変更。押下時も同色を維持（これまでは通常時と同じ色でhoverしても見た目の変化がなかった）

### 修正

- スクロールした状態のフォルダから、スクロールが発生するほど内容の多い別のフォルダへ移動した際、新しいギャラリーが前のフォルダのスクロール位置のまま表示されてしまう問題を修正。常に先頭から表示されるように（グリッドレイアウトでは、リサイズ時の再レイアウトでしか先頭に戻しておらず、フォルダ切り替え時には戻していなかった）

## [3.4.0] - 2026-07-08

### 追加

- 動画の「Convert to...」メニューに「Thumbnail」（header一括では「Thumbnails」）を追加。動画の冒頭付近（再生時間の10%地点、最大1秒）のフレームをJPEGとして書き出す。ライトボックスでは表示中の動画1本分をダウンロード、headerでは対象が複数ある場合サムネイルをまとめてzipでダウンロード

## [3.3.1] - 2026-07-08

### 修正

- 「Convert to...」プルダウンの固定幅が、最長の選択肢（プレースホルダー自体、または「PDF (combine into one)」）でぴったりの幅になっていたため、プルダウンの矢印アイコンの余白が確保できず、header・ライトボックスの両方でテキスト末尾と矢印が重なっていた問題を修正

## [3.3.0] - 2026-07-08

### 追加

- 動画変換：「Convert to...」（header一括・ライトボックス個別とも）に「Sound」を追加。動画から音声トラックをそのまま（再エンコードなし）取り出す。実際の出力コーデックは元データ次第（AAC、Opus等）。音声トラックが無いファイルは、一括ではスキップ、個別ではエラー表示
- ライトボックスの「Convert to...」が、表示中のファイルに応じて（画像用の形式一覧／「Sound」）自動で切り替わるように
- Settings & Informationダイアログの閉じるボタンに `title="Close"` を追加

### 変更

- アクセシビリティ改善：アプリ全体で14px未満だったfont-sizeをすべて14pxに引き上げ（ボタン、フォルダツリー、フッター、エラーメッセージ、空の状態や`file://`案内文、ライトボックスの各種コントロールなど）。ただし、ギャラリーのサムネイル帯のファイル名・画角サイズ表示、および読み込み中/失敗テキストと拡張子バッジは、小さいサムネイルでも崩れないよう現状維持
  - Settings & Informationダイアログは全体的に文字を大きく（見出し18px、セクションラベル14px、本文16px）
  - ギャラリーの拡張子バッジ（HEIC/PDF等）は、サムネイルサイズスライダーが中央以降になると12pxへ拡大
  - Downloadボタンは、font-size引き上げ後も高さが変わらないようpaddingを微調整

## [3.2.0] - 2026-07-07

### 追加

- header内「変換対象」プルダウンに「All」を追加。選択すると「Convert to...」が「Export as a Zip」の1択に切り替わり、今ギャラリーに表示中の全ファイル（フィルタ適用後、種類は問わない）を無変換のまま1つのzipにまとめてダウンロードできる
- Settings & Informationダイアログに「Export as a Zip」についての説明を追加。変換対応形式の一覧とは別のセクションとして独立させた

## [3.1.2] - 2026-07-07

### 追加

- header内「Convert to...」の前に「変換対象」プルダウン（Image / Video）を追加。今後の動画コンバーター機能に向けた土台。現状表示されている形式一覧は「Image」選択時のものと同じで、「Video」は仕様確定までの仮置き
  - 「Convert to...」プルダウンの横幅は、Image/Videoどちらの選択肢の中でも最長のものに合わせて固定。切り替えても幅がガタつかないように
- 新設したフッター内に、歯車アイコンの「Settings & Information」ボタンを追加。押すと、対応している（表示できる）ファイル形式と、変換できるファイル形式の一覧を示すダイアログが開く。今後の設定項目の置き場としても想定
- header内「Open Folder」ボタンと変換コントロールの間に縦区切り線を追加

### 変更

- フォルダツリーを常時表示にし、header内の表示/非表示切り替えボタンを廃止
- アプリ名とバージョン表記を、headerからフォルダツリー下の新しいフッター（1行分）へ移設し、アイコン表示を廃止。タイトルの文字の太さも、太字から標準に変更

## [3.1.1] - 2026-07-07

### 変更

- JPEG/PNG/GIF/WebP/BMPのギャラリーサムネイル生成を高速化。ファイルヘッダーから直接実寸を読み取り、`createImageBitmap`の縮小オプションでフル解像度ではなく最初から縮小した状態でデコードするように
- HEIC/HEIFのサムネイルデコードをメインスレッドからWeb Workerへ移動。サムネイル生成中もスクロールなどの操作が固まらないように

### 修正

- 大きなフォルダのサムネイル読み込み中に別のフォルダへ切り替えると、フォルダ切り替えのたびに同時デコードが際限なく積み重なり、タブがフリーズしたりブラウザがクラッシュしたりすることがあった問題を修正。サムネイル読み込みの同時実行数を少数に制限し、すでに離れたフォルダの読み込みは打ち切るように

## [3.1.0] - 2026-07-04

### 追加

- header内の一括変換プルダウンに、既存の「PDF (individual files)」に加えて「PDF (combine into one)」を追加。フォルダ内の画像をPDFに変換する際、ファイルごとに個別のPDF（zip）にするか、1画像1ページの単一の複数ページPDFにまとめるかを選べるように
  - 変換対象ファイルが2つ以上ないと選択できず、1つ以下の場合はエラーメッセージを表示

## [3.0.2] - 2026-07-03

### 修正

- ライトボックスの左右移動ボタンのhover色が、header内のアイコンボタン（タイルビュー・スライドショー等）の`#6c6c6c`と異なり`#3a3a3a`になっていたのを統一

## [3.0.1] - 2026-07-03

### 変更

- Downloadボタンのラベルに、「Open Folder」ボタンと同じ慣習で絵文字を追加：header内（一括）は📁Download、ライトボックス（個別ファイル）は📄Download

## [3.0.0] - 2026-07-03

### 追加

- 変換保存機能（画像 → WebP / PNG / JPEG / PDF）を追加。ビューワーだけでなくコンバーターとしての第一歩
  - 個別ファイル：ライトボックス下部に「Convert to...」セレクトとDownloadボタンを設置。選択した形式に再エンコードして、元の解像度のままダウンロード
  - フォルダ一括：同様のコントロールをツールバーの「Open Folder」の隣に設置。ギャラリーに表示中の変換可能なファイルをすべて変換。結果が1件ならそのままダウンロード、複数件なら表示中のフォルダ名のzipにまとめてダウンロード
  - 今回対応する変換元形式：HEIC/HEIF, JPEG, PNG, WebP, BMP, TIFF, AVIF（静止画のみ。動画・アニメGIF・APNGは今回未対応）
  - 形式未選択でDownloadを押した時、または（一括の場合）フォルダ内に変換可能なファイルが無い時は、Downloadボタンの隣にエラーメッセージを表示
  - ライトボックスでズーム中に変換すると、画像全体ではなくズーム選択範囲だけを実寸で切り出して保存する

### 変更

- 一括変換用のコントロールを置くスペース確保のため、ヘッダーのFilterフィールドを狭く変更（120px→60px）
- Downloadボタンを、透過背景ではっきり見えなかった配色から、専用の青系配色（背景 `#001C43`、ボーダー `#4D6EE1`、文字 `#DDDDDD`、hover時背景 `#47638A`）に変更
- ボタン・セレクト・入力欄など、視認性の低いグレー（`#767676`）だったボーダーの大半をwhiteに変更。レイアウトの境界線（ツールバー下端・フォルダツリーパネルの境界）はそのまま
- ライトボックスを開いている間、背後のコンテンツを`inert`にしてキーボードフォーカスがモーダルの外に漏れないように変更（モーダルとして正しい挙動に）

### 修正

- Downloadボタンに`:focus-visible`スタイルが無く、ブラウザ標準のフォーカスリングがボタンのボーダーと重なっていた問題を修正。他のボタンと同じフォーカスリングスタイルに統一
- ライトボックスの前後移動ボタンにも`:focus-visible`スタイルが無かったため追加。ボタン自体が大きいため、通常より広い`outline-offset`（4px）にしてリングが単体で視認できるように

## [2.4.1] - 2026-07-02

### 修正

- ズーム中（またはズーム選択モード中）に前後のファイルへ移動すると、移動先のライトボックスがズーム選択モードのまま開始してしまう不具合を修正（完全にズーム解除された状態で開始するように）
- ズーム選択モード中、前後移動ボタンがズーム選択用キャンバスに覆われてクリックできなかった問題を修正。キャンバスがnavボタンの列を避けて描画されるようになり、どのズーム状態でもボタンをクリックできるように

## [2.4.0] - 2026-07-02

### 追加

- ライトボックスに動画回転ボタンを追加：クリックごとに動画を左回りに90°回転。市松模様ボタン（不透明な動画には効果がなかった）と入れ替え

### 変更

- ズームと動画回転は併用不可に：回転中はズームボタンを、ズームモード中は回転ボタンを非表示。両方を組み合わせるとズーム選択範囲の座標がずれてしまうため

## [2.3.2] - 2026-06-29

### 修正

- ライトボックスで画像をダブルクリックすると全画面表示に；もう一度ダブルクリックまたはEscで解除
- アイコンボタン・ライトボックスボタンのフォーカスインジケーターとhover表示のアクセシビリティを改善

## [2.3.1] - 2026-06-29

### 修正

- タイルビューで再レイアウト時にスクロール位置がトップに戻ってしまう問題を修正（ギャラリーのクリア前にスクロール位置を保存するよう変更）
- タイルビューとデフォルトビューの切り替え時に、スライダーの値が反映されていなかった問題を修正
- ファイル選択ボタン経由でフォルダを開いた場合はリロードボタンを非表示に（この場合リロードは意味をなさないため）

### 変更

- フォルダの除外ルールを拡張：`$RECYCLE.BIN` だけでなく、`$` または `.` で始まるフォルダすべてをツリーから除外するよう変更

## [2.3.0] - 2026-06-29

### 追加

- タイルビューレイアウトモード：画像が縦横比を維持したまま、ビューポート幅いっぱいに並ぶJustifiedレイアウト；ツールバーの ◰ ボタンでグリッドビューとの切り替えが可能；タイルモード時はサイズスライダーが行の高さを制御

### 変更

- アイコンボタンの `aria-label` と `title` 属性を整理：常に同じ値で、クリック後の動作（アクション）を説明するよう統一
  - フォルダツリーの開閉ボタン：「Hide folder tree」 / 「Show folder tree」
  - 市松模様ボタン：「Switch to checker background」 / 「Switch to default background」
  - タイルビューボタン：「Switch to tile view」 / 「Switch to default view」
  - ライトボックスのCloseボタンに `title="Close"` を追加

### 削除

- ヘッダーのHEIC・PDFステータスバッジを削除（開発初期のデバッグ用バッジ、現在は不要）

## [2.2.1] - 2026-06-29

### 修正

- スライドショー中にファイルが切り替わるたびにズーム・市松・ループボタンが再表示されてしまう問題を修正
- スライドショーで `play video to end` にチェックが入っている場合、ループ再生が有効な動画が終端までいってもループしてしまい、スライドが進まなくなる問題を修正
- スライドショーで `play video to end` が未チェックの場合、スライド表示時間より短い動画が最後のコマでスライド表示時間の分だけ静止してしまう問題を修正（動画の再生終了時点で次のスライドへ進むよう変更）

## [2.2.0] - 2026-06-29

### 追加

- ソートプルダウンとサムネイルサイズスライダーにキーボードフォーカスインジケーターを追加
- フォルダツリーのツリー行・トグルボタンをTabキーでフォーカス可能に
- フォルダツリーのトグルボタンに `aria-expanded`（開閉状態の明示）と `aria-describedby`（フォルダ名との関連付け）を追加；Enter/Spaceで操作可能
- ランドマーク要素を整備：ツールバー（`<header>`）、フォルダツリー（`<nav>`）、ギャラリーエリア（`<main>`）
- 各ランドマーク内に `.sr-only` 見出し（「Toolbar」「Folder tree」「Gallery」）を追加；スクリーンリーダーの見出しジャンプでも移動可能に

### 変更

- ライトボックスの動画：初期状態を音声ON・ループONに変更

## [2.1.2] - 2026-06-29

### 追加

- Webサーバー上で動作している場合、初期画面にプライバシーノートを表示（データはサーバーに送信されない旨）

### 修正

- 大きな動画ファイルで、メタデータ読み込みの30秒タイムアウトにより「Unplayable」と誤表示される問題を修正；`error` イベントが再生不可を検出するため、タイムアウト自体を削除

## [2.1.1] - 2026-06-28

### 追加

- アプリヘッダーにバージョン番号を表示（ミュートカラー）

### 変更

- 初期状態の2つのdiv要素を1つに統合；ローカルサーバー案内は `file://` で動作時のみ表示
- HTTPでの初期表示を1行の英語テキストに簡略化
- UIテキスト・`title`・`aria-label` 属性の英語訳漏れを修正

### 修正

- サムネイルのエラーラベル（「Unplayable」「Failed to load」など）が断ち切られる前に複数行に折り返されるよう対応
- `$RECYCLE.BIN` フォルダをフォルダツリーから除外（ドラッグ＆ドロップ・フォルダ選択の両方）
- lightbox内で静止画が表示されない問題を修正（HTML `width`/`height` 属性がCSSを上書きしていた）

## [2.1.0] - 2026-06-28

### 追加

- 「HeV」アイコンをBase64エンコードしてdata URIのfaviconとして埋め込み

### 変更

- ヘッダーのアプリアイコンを「HeV」アイコンに変更
- 全UIテキスト・aria属性を英語化
- カラーパレット調整（ボーダー・バッジ・スクロールバー等）
- サムネ帯の背景を不透過に
- 市松模様・ズームボタンのON状態ハイライト強化
- lightbox内の画角表示・左右ボタン不透過化
- ズーム表示のheaderとlb-info両方を避けるマージン
- スライドショー開始を常にファイル番号1から

## [2.0.0] - 2026-06-28

### 追加

- 動画ループボタン（🔁）→ 動画表示時のみ表示
- スライドショーボタン（▷）→ ギャラリー表示時に出現
- スライドショー中は常にファイル番号1から開始・ループ
- 秒数入力欄 + 「play video to end」チェックボックス
- スライドショー中はズーム・市松・ループボタン非表示
- `L` キーでループトグル

### 変更

- アプリ名の正式名称を「HEIC etc Viewer」に決定し、ファイル名を「image-viewer.html」から「heic-etc-viewer」に変更

## [1.5.0] - 2026-06-28

### 追加

- ライトボックスに 🔍 ズームモードボタン
- ドラッグで矩形選択→選択範囲をライトボックスいっぱいに拡大表示
- 矩形外はクリップ（canvas描画方式で動画は遅延なし）
- 市松模様背景トグル（▦ ボタン、`C` キー）

### 変更

- ズームモード ON/OFF は `Z` キーでもトグル
- `Esc` でズーム解除 → モード終了 → lightbox を閉じる の順
- ウィンドウリサイズで追従
- PDF 表示時はズームボタン非表示

## [1.4.0] - 2026-06-28

### 追加

- PDF対応（PDF.jsで1ページ目をサムネ生成、ライトボックスはiframe表示）
- ICO対応（ブラウザネイティブで表示、マルチサイズICOは `ICO(Multi)` バッジ）
- `PDF: OK` ステータス表示
- バッジ色追加（PDF: 赤、ICO: 緑）

## [1.3.0] - 2026-06-27

### 追加

- 動画対応（MP4・WebM・MOV）
- 動画サムネイル生成（フレーム切り出し）
- MOV再生不可の場合は「Unplayable」バッジ表示
- ライトボックスで動画プレーヤー表示
- 動画サムネに ▶ オーバーレイ

### 変更

- 対応ファイル点数表示を「files」形式に

## [1.2.0] - 2026-06-27

### 追加

- 左側にフォルダツリーパネル（折りたたみ可能）
- ツリーの展開・折りたたみはトグルアイコン（▶）で、フォルダ名クリックは選択のみ
- ルートノードは自動展開
- ☰ボタンでツリーパネルの開閉

### 削除

- パンくずナビを廃止（ツリーで代替）

## [1.1.0] - 2026-06-27

### 追加

- HEIC/HEIF対応（libheif.js、マジックバイト判定で実体がJPEGのHEICも正しく処理）
- フォルダのドロップ対応（ドロップオーバーレイ付き）
- サブフォルダ一覧表示→クリックで中に入る（パンくずナビ付き）
- `HEIC: OK` ステータス表示

### 変更

- `file://` 判定（ドロップ無効化＋案内表示）
- `HEIC(JPEG)` バッジ表示

## [1.0.0] - 2026-06-25

### 追加

- 初回リリース
- ボタンでフォルダ選択（webkitdirectory）
- JPEG・PNG・WebP・GIF・AVIF・SVG・BMP・TIFF対応
- サムネイルグリッド表示
- クリックでライトボックス表示
- `←` `→` キーで前後移動、`Esc`で閉じる
- ファイル名フィルター、並び替え、サムネサイズスライダー
- ダークテーマ

