@echo off
title YouTube OPUS Indirici
echo ============================
echo  YouTube OPUS Indirici
echo ============================
set /p "url=Video linkini gir: "
echo.
echo Downloading...
Library\yt-dlp.exe -q --no-warnings --extract-audio --audio-format opus --audio-quality 192k --ffmpeg-location "Library" -o "%~dp0%%(title)s.%%(ext)s" "%url%"
