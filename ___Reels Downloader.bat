@echo off
title Instagram Reels Indirici
echo ============================
echo  Instagram Reels Indirici
echo ============================
echo (+18 icerikli reels'lari indirmek icin tarayaciyi kapatip oyle deneyin ;)
echo.
set /p "url=Video linkini gir: "

REM En yaygin tarayicilar
for %%b in (brave chrome chromium edge firefox opera vivaldi whale) do (
    Library\yt-dlp.exe --cookies-from-browser %%b -q --no-warnings --progress -f "bv*[height<=1920]+ba" --merge-output-format mp4 --ffmpeg-location "Library" -o "%~dp0%%(title)s.%%(ext)s" "%url%"
	if not errorlevel 1 (
 		goto end
	)
)
:end

echo.
echo Indirme tamamlandi Codec ceviriliyor...

for %%a in ("%~dp0*.mp4") do (
    Library\ffmpeg.exe -y -loglevel quiet -i "%%a" -c:v libx264 -preset fast -crf 18 -c:a aac -b:a 192k "%%~dpna_temp.mp4"
    del "%%a"
    ren "%%~dpna_temp.mp4" "%%~nxa"
)
