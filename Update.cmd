@echo off
cd /d "%~dp0"
tasklist /FI "IMAGENAME eq BatteryHubOverlay.exe" | find /I "BatteryHubOverlay.exe" >nul
if not errorlevel 1 (echo Bitte Overlay zuerst ueber das Tray-Menue beenden. & pause & exit /b 1)
"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /out:BatteryHubOverlay.exe /r:System.Windows.Forms.dll /r:System.Drawing.dll /r:System.Xml.dll /r:"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\WPF\UIAutomationClient.dll" /r:"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\WPF\UIAutomationTypes.dll" /r:"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\WPF\WindowsBase.dll" BatteryHubOverlay.cs
if errorlevel 1 (pause & exit /b 1)
start "" "%~dp0BatteryHubOverlay.exe"
