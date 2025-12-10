@echo off
title YouTube MP3 Indirici
echo ============================
echo  YouTube MP3 Indirici
echo ============================
set /p "url=Video linkini gir: "
echo.
echo Downloading...
Library\yt-dlp.exe -q --no-warnings --extract-audio --audio-format mp3 --audio-quality 320k --ffmpeg-location "Library" -o "%~dp0%%(title)s.%%(ext)s" "%url%"
