@echo off
title YouTube Shorts MP4 Indirici
echo =============================
echo  YouTube Shorts MP4 Indirici
echo =============================
set /p "url=Video linkini gir: "

Library\yt-dlp.exe -q --no-warnings --progress -f "bv*[height<=1920]+ba" --merge-output-format mp4 --ffmpeg-location "Library" -o "%~dp0%%(title)s.%%(ext)s" "%url%"

echo.
echo Indirme tamamlandi Codec ceviriliyor...

for %%a in ("%~dp0*.mp4") do (
    Library\ffmpeg.exe -y -loglevel quiet -i "%%a" -c:v libx264 -preset fast -crf 18 -c:a aac -b:a 192k "%%~dpna_temp.mp4"
    del "%%a"
    ren "%%~dpna_temp.mp4" "%%~nxa"
)
