@echo off
setlocal EnableDelayedExpansion

:: Pencere Ayarları
title Stereo to Mono Converter


:: FFmpeg Yolu
set "ffmpeg_exe=%~dp0Library\ffmpeg.exe"

:: FFmpeg Kontrolü
if not exist "%ffmpeg_exe%" (
    echo HATA: ffmpeg.exe bulunamadi!
    echo Library klasorunu kontrol edin.
    pause
    exit
)

:BASLA
cls
echo ========================================================
echo   STEREO - MONO CEVIRICI (Kalite Korumali)
echo ========================================================
echo.

:: Dosyayı iste
set /p "giris_dosyasi=Mono yapmak icin surukle birak: "

:: Eğer boş enter yapılırsa başa dön
if "%giris_dosyasi%"=="" goto BASLA

:: Tırnak işaretlerini temizle (İlk kodun çalışan yöntemi)
set "giris_dosyasi=%giris_dosyasi:"=%"

:: Dosya uzantısını ve adını al
for %%F in ("%giris_dosyasi%") do (
    set "dosya_adi=%%~nF"
    set "uzanti=%%~xF"
)

:: Çıktı ismini belirle
set "cikti_dosyasi=%~dp0%dosya_adi%_mono%uzanti%"

:: --- KALİTE AYARI (Burayı ekledim) ---
:: Varsayılan ayar (MP3 vb. için en yüksek kalite)
set "kalite_kodu=-q:a 0"

:: Eğer dosya WAV ise, ayarı değiştir (24-bit koruma)
if /I "%uzanti%"==".wav" (
    echo.
    echo [BILGI] WAV dosyasi algilandi. 24-Bit kalitesi korunuyor...
    set "kalite_kodu=-c:a pcm_s24le"
)
:: -------------------------------------

echo.
echo Islem yapiliyor...
echo --------------------------------------------------------

:: Çalıştırma Komutu
"%ffmpeg_exe%" -i "%giris_dosyasi%" -ac 1 -c:v copy %kalite_kodu% "%cikti_dosyasi%"

echo.
echo ========================================================
if %errorlevel% equ 0 (
    echo ISLEM TAMAMLANDI!
    echo Dosya: %dosya_adi%_mono%uzanti%
) else (
    echo BIR HATA OLUSTU!
)
echo ========================================================
echo.
