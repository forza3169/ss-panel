@echo off
chcp 65001 >nul
title SS Kontrol ve HTA Paneli

:: --- BAT DOSYASINI YONETICI OLARAK AC ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:MENU
cls
echo ==========================================================
echo         SS KONTROL VE HTA PANELI (YONETICI)
echo ==========================================================
echo [1] DOOMSDAY DETECTOR
echo [2] DOOMSDAY FINDER
echo [3] YARP MOD ANALIZI
echo [4] IMZALAR
echo [5] JOURNAL LOG BYPASS
echo [6] PREFETCH INTEGRITY
echo [7] BAM PARSER
echo [8] BAM
echo [9] HTA ARAC PANELINI AC (32 Arac)
echo [0] Cikis
echo ==========================================================
set /p secim="Numara girin (0-9): "

if "%secim%"=="1" set "PS_URL=https://raw.githubusercontent.com/zedoonvm1/powershell-scripts/refs/heads/main/DoomsDayDetector.ps1" & goto PS_AC
if "%secim%"=="2" set "PS_URL=https://raw.githubusercontent.com/praiselily/lilith-ps/refs/heads/main/DoomsdayFinder.ps1" & goto PS_AC
if "%secim%"=="3" set "PS_URL=https://raw.githubusercontent.com/YarpLetapStan/PowershellScripts/refs/heads/main/YarpsModAnalyzer6.0.ps1" & goto PS_AC
if "%secim%"=="4" set "PS_URL=https://raw.githubusercontent.com/spokwn/powershells/refs/heads/main/signatures.ps1" & goto PS_AC
if "%secim%"=="5" set "PS_URL=https://raw.githubusercontent.com/praiselily/lilith-ps/refs/heads/main/Services.ps1" & goto PS_AC
if "%secim%"=="6" set "PS_URL=https://raw.githubusercontent.com/bacanoicua/Screenshare/main/RedLotusPrefetchIntegrityAnalyzer.ps1" & goto PS_AC
if "%secim%"=="7" set "PS_URL=https://raw.githubusercontent.com/PureIntent/ScreenShare/main/RedLotusBam.ps1" & goto PS_AC
if "%secim%"=="8" set "PS_URL=https://raw.githubusercontent.com/Florinyoq/Screenshare/refs/heads/main/bam.ps1" & goto PS_AC
if "%secim%"=="9" goto HTA_AC
if "%secim%"=="0" exit
goto MENU

:PS_AC
echo Yoneticili Terminal aciliyor...
wt -w 0 new-tab powershell -NoExit -ExecutionPolicy Bypass -Command "Invoke-Expression (Invoke-RestMethod '%PS_URL%')"
goto MENU

:HTA_AC
set "HTA_URL=https://raw.githubusercontent.com/forza3169/ss-panel/refs/heads/main/SS_Panel.hta"
set "HTA_HEDEF=%TEMP%\SS_Arac_Paneli.hta"
echo HTA paneli indiriliyor ve aciliyor...
curl -L -s "%HTA_URL%" -o "%HTA_HEDEF%"
if exist "%HTA_HEDEF%" (
    start "" mshta.exe "%HTA_HEDEF%"
) else (
    echo HATA: SS_Panel.hta indirilemedi!
    pause
)
goto MENU
