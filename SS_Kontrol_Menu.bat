:HTA_AC
echo HTA paneli hazirlaniyor ve aciliyor...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$hta = @'
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>SS Arac Paneli (Kare)</title>
  <HTA:APPLICATION ID="SSPanelKare" APPLICATIONNAME="SSPanelKare" SCROLL="yes" SINGLEINSTANCE="yes" WINDOWSTATE="normal" MAXIMIZEBUTTON="no" />
  <style>
    body { background-color: #18181b; color: #f4f4f5; font-family: 'Segoe UI', sans-serif; padding: 12px; margin: 0; }
    h3 { margin: 0 0 10px 0; font-size: 14px; color: #38bdf8; border-bottom: 1px solid #27272a; padding-bottom: 6px; }
    .grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 6px; padding-bottom: 44px; }
    button { width: 100%; height: 46px; padding: 6px 8px; background-color: #27272a; color: #ffffff; border: 1px solid #3f3f46; border-radius: 2px; font-size: 11px; line-height: 1.25; cursor: pointer; text-align: left; overflow: hidden; }
    button:hover { background-color: #0284c7; border-color: #38bdf8; }
    #durum { position: fixed; left: 0; right: 0; bottom: 0; background-color: #09090b; border-top: 1px solid #27272a; padding: 8px 12px; font-size: 11px; color: #a1a1aa; }
  </style>
  <script language="VBScript">
    Sub Window_OnLoad
      window.resizeTo 520, 520
    End Sub
    Sub IndirZip(ad, url, dosyaAdi)
      document.getElementById("durum").innerText = ad & " indiriliyor ve cikariliyor..."
      Set shell = CreateObject("WScript.Shell")
      hedef = shell.ExpandEnvironmentStrings("%USERPROFILE%\Desktop\SS_Tools")
      zipYolu = hedef & "\" & dosyaAdi
      komut = "cmd /c mkdir """ & hedef & """ 2>nul & curl -L -s -o """ & zipYolu & """ """ & url & """ & tar -xf """ & zipYolu & """ -C """ & hedef & """ 2>nul || powershell -NoProfile -Command ""Expand-Archive -Path '" & zipYolu & "' -DestinationPath '" & hedef & "' -Force"" & del /q """ & zipYolu & """ 2>nul & start """" """ & hedef & """"
      shell.Run komut, 0, True
      document.getElementById("durum").innerText = ad & " hazir! (Masaustu\SS_Tools)"
    End Sub
    Sub IndirExe(ad, url, dosyaAdi)
      document.getElementById("durum").innerText = ad & " indiriliyor..."
      Set shell = CreateObject("WScript.Shell")
      hedef = shell.ExpandEnvironmentStrings("%USERPROFILE%\Desktop\SS_Tools")
      komut = "cmd /c mkdir """ & hedef & """ 2>nul & curl -L -s -o """ & hedef & "\" & dosyaAdi & """ """ & url & """ & start """" """ & hedef & """"
      shell.Run komut, 0, True
      document.getElementById("durum").innerText = ad & " indirildi! (Masaustu\SS_Tools)"
    End Sub
    Sub AcSayfa(ad, url)
      document.getElementById("durum").innerText = ad & " sayfasi aciliyor..."
      Set shell = CreateObject("WScript.Shell")
      shell.Run "cmd /c start """" """ & url & """", 0, False
    End Sub
  </script>
</head>
<body>
  <h3>SS Arac Indirici (Kare Panel)</h3>
  <div class="grid">
    <button onclick="IndirZip 'LastActivityView', 'https://www.nirsoft.net/utils/lastactivityview.zip', 'lastactivityview.zip'">1. LastActivityView</button>
    <button onclick="IndirZip 'UsbDriveLog', 'https://www.nirsoft.net/utils/usbdrivelog.zip', 'usbdrivelog.zip'">2. UsbDriveLog</button>
    <button onclick="AcSayfa 'System Informer', 'https://system-informer.com/'">3. System Informer</button>
    <button onclick="AcSayfa 'Orbdiff Tools', 'https://github.com/Orbdiff'">4. Orbdiff Tools</button>
    <button onclick="AcSayfa 'FolderChangesView', 'https://www.nirsoft.net/utils/folder_changes_view.html'">5. FolderChangesView</button>
    <button onclick="AcSayfa 'DLL Detector', 'https://www.nirsoft.net/utils/injected_dll.html'">6. DLL Detector</button>
    <button onclick="AcSayfa 'Everything', 'https://www.voidtools.com/tr-tr/'">7. Everything</button>
    <button onclick="AcSayfa 'WinPrefetchView', 'https://www.nirsoft.net/utils/win_prefetch_view.html'">8. WinPrefetchView</button>
    <button onclick="AcSayfa 'BrowserDownloadsView', 'https://www.nirsoft.net/utils/web_browser_downloads_view.html'">9. BrowserDownloadsView</button>
    <button onclick="AcSayfa 'Journal Tool', 'https://dl.echo.ac/tool/journal'">10. Journal Tool</button>
    <button onclick="IndirExe 'Process Hacker', 'https://sourceforge.net/projects/processhacker/files/processhacker2/processhacker-2.39-setup.exe/download', 'processhacker-2.39-setup.exe'">11. Process Hacker</button>
    <button onclick="AcSayfa 'ExecutedProgramsList', 'https://www.nirsoft.net/utils/executed_programs_list.html'">12. ExecutedProgramsList</button>
    <button onclick="AcSayfa 'Echo', 'https://echo.ac/'">13. Echo</button>
    <button onclick="AcSayfa 'MUICacheView', 'https://www.nirsoft.net/utils/muicache_view.html'">14. MUICacheView</button>
    <button onclick="AcSayfa 'JumpListsView', 'https://www.nirsoft.net/utils/jump_lists_view.html'">15. JumpListsView</button>
    <button onclick="AcSayfa 'RegistryChangesView', 'https://www.nirsoft.net/utils/registry_changes_view.html'">16. RegistryChangesView</button>
    <button onclick="AcSayfa 'LoadedDllsView', 'https://www.nirsoft.net/utils/loaded_dll_view.html'">17. LoadedDllsView</button>
    <button onclick="AcSayfa 'BrowsingHistoryView', 'https://www.nirsoft.net/utils/browsing_history_view.html'">18. BrowsingHistoryView</button>
    <button onclick="AcSayfa 'FullEventLogView', 'https://www.nirsoft.net/utils/full_event_log_view.html'">19. FullEventLogView</button>
    <button onclick="AcSayfa 'RecentFilesView', 'https://www.nirsoft.net/utils/recent_files_view.html'">20. RecentFilesView</button>
    <button onclick="AcSayfa 'USBDeview', 'https://www.nirsoft.net/utils/usb_devices_view.html'">21. USBDeview</button>
    <button onclick="AcSayfa 'ShellBagsView', 'https://www.nirsoft.net/utils/shell_bags_view.html'">22. ShellBagsView</button>
    <button onclick="AcSayfa 'RegScanner', 'https://www.nirsoft.net/utils/regscanner.html'">23. RegScanner</button>
    <button onclick="AcSayfa 'ShellBagAnalyzer', 'https://privazer.com/tr/download-shellbag-analyzer-shellbag-cleaner.php'">24. ShellBagAnalyzer</button>
    <button onclick="IndirExe 'RedLotus Mod Analyzer', 'https://github.com/ItzIceHere/RedLotus-Mod-Analyzer/releases/download/RL/RedLotusModAnalyzer.exe', 'RedLotusModAnalyzer.exe'">25. RedLotus Mod Analyzer</button>
    <button onclick="AcSayfa 'UserAssistView', 'https://www.nirsoft.net/utils/userassist_view.html'">26. UserAssistView</button>
    <button onclick="AcSayfa 'JournalTrace', 'https://github.com/ponei/JournalTrace/releases'">27. JournalTrace</button>
    <button onclick="IndirExe 'InjGen', 'https://github.com/NotRequiem/InjGen/releases/download/v2.0/InjGen.exe', 'InjGen.exe'">28. InjGen</button>
    <button onclick="AcSayfa 'USERASSIST (NirSoft)', 'https://www.nirsoft.net/utils/userassist_view.html'">29a. USERASSIST NirSoft</button>
    <button onclick="AcSayfa 'USERASSIST (Orbdiff)', 'https://github.com/Orbdiff/UserAssistView/'">29b. USERASSIST Orbdiff</button>
    <button onclick="AcSayfa 'BAMReveal by Orbdiff', 'https://github.com/Orbdiff/BAMReveal/'">30. BAMReveal</button>
    <button onclick="AcSayfa 'PrefetchView by Orbdiff', 'https://github.com/Orbdiff/PrefetchView/'">31. PrefetchView</button>
    <button onclick="AcSayfa 'PFTrace by Orbdiff', 'https://github.com/Orbdiff'">32. PFTrace</button>
  </div>
  <div id="durum">Hazir. Kare panel acildi.</div>
</body>
</html>
'@; [System.IO.File]::WriteAllText('%TEMP%\SS_Arac_Paneli.hta', $hta, [System.Text.Encoding]::UTF8)"
start "" mshta.exe "%TEMP%\SS_Arac_Paneli.hta"
goto MENU
