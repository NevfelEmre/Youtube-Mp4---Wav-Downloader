@echo off
setlocal enabledelayedexpansion
title Tersine Cevirici

echo ============================
echo   Tersine Cevirici
echo ============================

:: This .bat file's location
set "BASEDIR=%~dp0"

:: FFmpeg path (inside Library folder)
set "FFMPEG=%BASEDIR%Library\ffmpeg.exe"

:: Ask user for file path
set /p "INPUT=Sesi veya videoyu buraya surukle: "
:: Remove quotes
set "INPUT=%INPUT:"=%"

:: Get only file name and extension
for %%F in ("%INPUT%") do (
    set "FNAME=%%~nF"
    set "EXT=%%~xF"
)

:: Output file path (same folder as .bat, prefix Reverse_)
set "OUTPUT=%BASEDIR%Reverse_!FNAME!!EXT!"

echo.
echo Reversing...

:: Run FFmpeg silently
"%FFMPEG%" -v quiet -i "%INPUT%" -vf reverse -af areverse "%OUTPUT%"

