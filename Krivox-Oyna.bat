@echo off
chcp 65001 >nul
title KRIVOX 2018M - Oyuncu Baslatici
cd /d "%~dp0"

REM =====================================================================
REM Sunucu sahibi asagidaki varsayilan IP ve Port degerini degistirebilir.
REM =====================================================================
set "DEFAULT_HOST=127.0.0.1"
set "DEFAULT_PORT=2005"

if not exist "RFD.exe" (
    echo [HATA] RFD.exe bu klasorde bulunamadi!
    echo Lutfen arsivin tamamini bir klasore cikardigindan emin ol.
    pause
    exit /b 1
)

echo ==================================================
echo             KRIVOX 2018M OYUNCU BASLATICI
echo ==================================================
echo.
set /p "KRIVOX_USER=Kullanici adin [Player1]: "
if "%KRIVOX_USER%"=="" set "KRIVOX_USER=Player1"

set /p "KRIVOX_HOST=Sunucu IP / Adres [%DEFAULT_HOST%]: "
if "%KRIVOX_HOST%"=="" set "KRIVOX_HOST=%DEFAULT_HOST%"

set /p "KRIVOX_PORT=Sunucu Port [%DEFAULT_PORT%]: "
if "%KRIVOX_PORT%"=="" set "KRIVOX_PORT=%DEFAULT_PORT%"

echo.
echo [KRIVOX] %KRIVOX_HOST%:%KRIVOX_PORT% sunucusuna "%KRIVOX_USER%" olarak baglaniliyor...
echo (Ilk acilista RFD.exe 2018M istemci dosyalarini otomatik indirebilir.)
echo.

start "" "%~dp0RFD.exe" player --web_host %KRIVOX_HOST% --web_port %KRIVOX_PORT% --rcc_host %KRIVOX_HOST% --rcc_port %KRIVOX_PORT% --user_code "%KRIVOX_USER%"
exit /b 0
