@echo off
chcp 65001 >nul
title SS Kontrol ve HTA Paneli

:: --- BAT DOSYASINI YONETICI OLARAK AC ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "HTA_YOLU=%TEMP%\SS_Arac_Paneli.hta"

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
echo HTA paneli hazirlaniyor ve aciliyor...
(
echo ^<!DOCTYPE html^>
echo ^<html^>
echo ^<head^>
echo ^<title^>SS Arac Paneli ^(Kare^)^</title^>
echo ^<HTA:APPLICATION ID="SSPanelKare" APPLICATIONNAME="SSPanelKare" SCROLL="yes" SINGLEINSTANCE="yes" WINDOWSTATE="normal" /^>
echo ^<style^>
echo body { background-color: #18181b; color: #f4f4f5; font-family: 'Segoe UI', sans-serif; padding: 12px; margin: 0; }
echo h3 { margin: 0 0 10px 0; font-size: 14px; color: #38bdf8; border-bottom: 1px solid #27272a; padding-bottom: 6px; }
echo .grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 6px; padding-bottom: 44px; }
echo button { width: 100%%; height: 46px; padding: 6px 8px; background-color: #27272a; color: #ffffff; border: 1px solid #3f3f46; border-radius: 2px; font-size: 11px; line-height: 1.25; cursor: pointer; text-align: left; overflow: hidden; }
echo button:hover { background-color: #0284c7; border-color: #38bdf8; }
echo #durum { position: fixed; left: 0; right: 0; bottom: 0; background-color: #09090b; border-top: 1px solid #27272a; padding: 8px 12px; font-size: 11px; color: #a1a1aa; }
echo ^</style^>
echo ^<script language="VBScript"^>
echo Sub Window_OnLoad
echo   window.resizeTo 520, 520
echo End Sub
echo Sub IndirZip(ad, url, dosyaAdi)
echo   document.getElementById("durum").innerText = ad ^& " indiriliyor ve cikariliyor..."
echo   Set shell = CreateObject("WScript.Shell"^)
echo   hedef = shell.ExpandEnvironmentStrings("%%USERPROFILE%%\Desktop\SS_Tools"^)
echo   zipYolu = hedef ^& "\" ^& dosyaAdi
echo   komut = "cmd /c mkdir """ ^& hedef ^& """ 2^>nul & curl -L -s -o """ ^& zipYolu ^& """ """ ^& url ^& """ & tar -xf """ ^& zipYolu ^& """ -C """ ^& hedef ^& """ 2^>nul || powershell -NoProfile -Command ""Expand-Archive -Path '" ^& zipYolu ^& "' -DestinationPath '" ^& hedef ^& "' -Force"" & del /q """ ^& zipYolu ^& """ 2^>nul & start """" """ ^& hedef ^& """"
echo   shell.Run komut, 0, True
echo   document.getElementById("durum").innerText = ad ^& " hazir! ^(Masaustu\SS_Tools^)"
echo End Sub
echo Sub IndirExe(ad, url, dosyaAdi)
echo   document.getElementById("durum").innerText = ad ^& " indiriliyor..."
echo   Set shell = CreateObject("WScript.Shell"^)
echo   hedef = shell.ExpandEnvironmentStrings("%%USERPROFILE%%\Desktop\SS_Tools"^)
echo   komut = "cmd /c mkdir """ ^& hedef ^& """ 2^>nul & curl -L -s -o """ ^& hedef ^& "\" ^& dosyaAdi ^& """ """ ^& url ^& """ & start """" """ ^& hedef ^& """"
echo   shell.Run komut, 0, True
echo   document.getElementById("durum").innerText = ad ^& " indirildi! ^(Masaustu\SS_Tools^)"
echo End Sub
echo Sub AcSayfa(ad, url)
echo   document.getElementById("durum").innerText = ad ^& " sayfasi aciliyor..."
echo   Set shell = CreateObject("WScript.Shell"^)
echo   shell.Run "cmd /c start """" """ ^& url ^& """", 0, False
echo End Sub
echo ^</script^>
echo ^</head^>
echo ^<body^>
echo ^<h3^>SS Arac Indirici ^(Kare Panel^)^</h3^>
echo ^<div class="grid"^>
echo ^<button onclick="IndirZip 'LastActivityView', 'https://www.nirsoft.net/utils/lastactivityview.zip', 'lastactivityview.zip'"^>1. LastActivityView^</button^>
echo ^<button onclick="IndirZip 'UsbDriveLog', 'https://www.nirsoft.net/utils/usbdrivelog.zip', 'usbdrivelog.zip'"^>2. UsbDriveLog^</button^>
echo ^<button onclick="AcSayfa 'System Informer', 'https://system-informer.com/'"^>3. System Informer^</button^>
echo ^<button onclick="AcSayfa 'Orbdiff Tools', 'https://github.com/Orbdiff'"^>4. Orbdiff Tools^</button^>
echo ^<button onclick="AcSayfa 'FolderChangesView', 'https://www.nirsoft.net/utils/folder_changes_view.html'"^>5. FolderChangesView^</button^>
echo ^<button onclick="AcSayfa 'DLL Detector', 'https://www.nirsoft.net/utils/injected_dll.html'"^>6. DLL Detector^</button^>
echo ^<button onclick="AcSayfa 'Everything', 'https://www.voidtools.com/tr-tr/'"^>7. Everything^</button^>
echo ^<button onclick="AcSayfa 'WinPrefetchView', 'https://www.nirsoft.net/utils/win_prefetch_view.html'"^>8. WinPrefetchView^</button^>
echo ^<button onclick="AcSayfa 'BrowserDownloadsView', 'https://www.nirsoft.net/utils/web_browser_downloads_view.html'"^>9. BrowserDownloadsView^</button^>
echo ^<button onclick="AcSayfa 'Journal Tool', 'https://dl.echo.ac/tool/journal'"^>10. Journal Tool^</button^>
echo ^<button onclick="IndirExe 'Process Hacker', 'https://sourceforge.net/projects/processhacker/files/processhacker2/processhacker-2.39-setup.exe/download', 'processhacker-2.39-setup.exe'"^>11. Process Hacker^</button^>
echo ^<button onclick="AcSayfa 'ExecutedProgramsList', 'https://www.nirsoft.net/utils/executed_programs_list.html'"^>12. ExecutedProgramsList^</button^>
echo ^<button onclick="AcSayfa 'Echo', 'https://echo.ac/'"^>13. Echo^</button^>
echo ^<button onclick="AcSayfa 'MUICacheView', 'https://www.nirsoft.net/utils/muicache_view.html'"^>14. MUICacheView^</button^>
echo ^<button onclick="AcSayfa 'JumpListsView', 'https://www.nirsoft.net/utils/jump_lists_view.html'"^>15. JumpListsView^</button^>
echo ^<button onclick="AcSayfa 'RegistryChangesView', 'https://www.nirsoft.net/utils/registry_changes_view.html'"^>16. RegistryChangesView^</button^>
echo ^<button onclick="AcSayfa 'LoadedDllsView', 'https://www.nirsoft.net/utils/loaded_dll_view.html'"^>17. LoadedDllsView^</button^>
echo ^<button onclick="AcSayfa 'BrowsingHistoryView', 'https://www.nirsoft.net/utils/browsing_history_view.html'"^>18. BrowsingHistoryView^</button^>
echo ^<button onclick="AcSayfa 'FullEventLogView', 'https://www.nirsoft.net/utils/full_event_log_view.html'"^>19. FullEventLogView^</button^>
echo ^<button onclick="AcSayfa 'RecentFilesView', 'https://www.nirsoft.net/utils/recent_files_view.html'"^>20. RecentFilesView^</button^>
echo ^<button onclick="AcSayfa 'USBDeview', 'https://www.nirsoft.net/utils/usb_devices_view.html'"^>21. USBDeview^</button^>
echo ^<button onclick="AcSayfa 'ShellBagsView', 'https://www.nirsoft.net/utils/shell_bags_view.html'"^>22. ShellBagsView^</button^>
echo ^<button onclick="AcSayfa 'RegScanner', 'https://www.nirsoft.net/utils/regscanner.html'"^>23. RegScanner^</button^>
echo ^<button onclick="AcSayfa 'ShellBagAnalyzer', 'https://privazer.com/tr/download-shellbag-analyzer-shellbag-cleaner.php'"^>24. ShellBagAnalyzer^</button^>
echo ^<button onclick="IndirExe 'RedLotus Mod Analyzer', 'https://github.com/ItzIceHere/RedLotus-Mod-Analyzer/releases/download/RL/RedLotusModAnalyzer.exe', 'RedLotusModAnalyzer.exe'"^>25. RedLotus Mod Analyzer^</button^>
echo ^<button onclick="AcSayfa 'UserAssistView', 'https://www.nirsoft.net/utils/userassist_view.html'"^>26. UserAssistView^</button^>
echo ^<button onclick="AcSayfa 'JournalTrace', 'https://github.com/ponei/JournalTrace/releases'"^>27. JournalTrace^</button^>
echo ^<button onclick="IndirExe 'InjGen', 'https://github.com/NotRequiem/InjGen/releases/download/v2.0/InjGen.exe', 'InjGen.exe'"^>28. InjGen^</button^>
echo ^<button onclick="AcSayfa 'USERASSIST ^(NirSoft^)', 'https://www.nirsoft.net/utils/userassist_view.html'"^>29a. USERASSIST NirSoft^</button^>
echo ^<button onclick="AcSayfa 'USERASSIST ^(Orbdiff^)', 'https://github.com/Orbdiff/UserAssistView/'"^>29b. USERASSIST Orbdiff^</button^>
echo ^<button onclick="AcSayfa 'BAMReveal by Orbdiff', 'https://github.com/Orbdiff/BAMReveal/'"^>30. BAMReveal^</button^>
echo ^<button onclick="AcSayfa 'PrefetchView by Orbdiff', 'https://github.com/Orbdiff/PrefetchView/'"^>31. PrefetchView^</button^>
echo ^<button onclick="AcSayfa 'PFTrace by Orbdiff', 'https://github.com/Orbdiff'"^>32. PFTrace^</button^>
echo ^</div^>
echo ^<div id="durum"^>Hazir. Kare panel acildi.^</div^>
echo ^</body^>
echo ^</html^>
) > "%HTA_YOLU%"
start "" mshta.exe "%HTA_YOLU%"
goto MENU
