@echo off
setlocal enabledelayedexpansion
title WAV Transcriber

echo ============================
echo    WAV Transcriber
echo ============================
echo.
:: This .bat file's location
set "BASEDIR=%~dp0"

:: Whisper.exe yolu (Library klasöründe)
set "WHISPER=%BASEDIR%WhisperLibrary\whisper-cli.exe"
set "MODEL=%BASEDIR%WhisperLibrary\ggml-large-v3-turbo.bin"

:: Ask user for file path
set /p "INPUT=WAV sesi buraya surukle: "

:: Remove quotes
set "INPUT=%INPUT:"=%"

:: Get only file name
for %%F in ("%INPUT%") do (
    set "FNAME=%%~nF"
    set "EXT=%%~xF"
)

:: Output file prefix (no extension)
set "OPREFIX=%BASEDIR%!FNAME!"

echo.
echo Transcribing...
start /min "" cmd /c "WAV Transcriber.bat"
:: Metin çıktısı (TXT)
:: "%WHISPER%" -m "%MODEL%" -f "%INPUT%" -otxt -of "%OPREFIX%" -l tr >nul 2>&1

:: Zaman damgaları (SRT)
"%WHISPER%" -m "%MODEL%" -f "%INPUT%" -osrt -of "%OPREFIX%" -l tr >nul 2>&1

start "" "C:\Windows\Media\Windows Notify System Generic.wav"
