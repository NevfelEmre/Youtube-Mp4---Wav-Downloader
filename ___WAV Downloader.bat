@echo off
title YouTube WAV Indirici
echo ============================
echo  YouTube WAV Indirici
echo ============================
set /p "url=Video linkini gir: "
echo.
echo Downloading...
Library\yt-dlp.exe -q --no-warnings --extract-audio --audio-format wav --audio-quality 0 --ffmpeg-location "Library" -o "%~dp0%%(title)s.%%(ext)s" "%url%"



