@echo off
setlocal enabledelayedexpansion
title Any To WAV Converter

echo ============================
echo    Any To WAV Converter
echo ============================
echo.
:: This .bat file's location
set "BASEDIR=%~dp0"

:: FFmpeg path (inside Library folder)
set "FFMPEG=%BASEDIR%Library\ffmpeg.exe"

:: Ask user for file path
set /p "INPUT=Sesi veya videoyu buraya surukle: "
:: Remove quotes
set "INPUT=%INPUT:"=%"

:: Get only file name
for %%F in ("%INPUT%") do (
    set "FNAME=%%~nF"
    set "EXT=%%~xF"
)

:: Output file path (same folder as input, but .wav extension)
set "OUTPUT=%BASEDIR%!FNAME!.wav"

echo.
echo Converting !EXT! to WAV...

:: Run FFmpeg silently
"%FFMPEG%" -hide_banner -loglevel error -i "%INPUT%" -ar 44100 -ac 2 "%OUTPUT%"


