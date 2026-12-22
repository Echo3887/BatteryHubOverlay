# BatteryHub Overlay

Independent Windows desktop and in-game battery overlay for the **Corsair HS80 RGB Wireless** (non-MAX), using [BatteryHub Taskbar](https://github.com/ferloom/Wireless-Device-Battery-Monitor). Version 0.4.2 was manually tested on Windows 11 with BatteryHub Taskbar 2.9.0.

[Build checks](https://github.com/Echo3887/BatteryHubOverlay/actions) · [Changelog](CHANGELOG.md) · [Release checklist](RELEASE.md)

## Features

- Transparent, always-on-top, click-through overlay with battery percentage, charging indicator and optional charging animation.
- Bar, ring or text-only layout; configurable fonts, colors, thresholds, opacity, outlines, glow, background and PNG/ICO device icon.
- Single or multiple monitors, clickable monitor map, shared relative or individual positions, position locking and reset.
- Optional suppression when the foreground window covers a monitor.
- Localized settings interface with light/dark theme, live preview and Apply enabled only for pending appearance changes.
- Windows autostart, XML configuration export/import/reset and live diagnostics.
- Selective BatteryHub 2.9 settings import with comparison and preview. Changes are staged until OK or Apply.
- One shared UI Automation polling worker (approximately every two seconds), no additional USB polling, game injection or game hooks.

## Requirements

- 64-bit Windows with desktop .NET Framework 4.x and its C# compiler (tested on Windows 11).
- BatteryHub Taskbar 2.9.0 and a recognized Corsair HS80 RGB Wireless receiver.
- A writable installation folder. Git is optional for initial installation and required for the Git update command.
- No Visual Studio, NuGet packages, Windows App SDK or administrator privileges are required for normal operation.

## Installation

1. Install BatteryHub Taskbar from its [official releases](https://github.com/ferloom/Wireless-Device-Battery-Monitor/releases).
2. In BatteryHub, enable **Show as notification-area icons** (Appearance / Icons). Keep the HS80 notification icon visible in the Windows taskbar.
3. Clone this repository or extract its source archive into a writable folder.
4. Run `Start.cmd`. It compiles and launches the overlay.
5. Double-click the overlay tray icon to open settings. Unlock the position to drag the overlay, then lock it again.

```powershell
git clone https://github.com/Echo3887/BatteryHubOverlay.git
cd BatteryHubOverlay
cmd.exe /c Start.cmd
```

## Updating

For an existing Git checkout at D:\BatteryHubOverlay:

```powershell
cd D:\BatteryHubOverlay; git pull --ff-only origin main; if ($LASTEXITCODE -eq 0) { Get-Process BatteryHubOverlay -ErrorAction SilentlyContinue | Stop-Process -Force; cmd.exe /c Update.cmd }
```

Alternatively, exit via the tray menu and run Update.cmd after updating the source. Back up config.xml before replacing files. The scripts use the Windows .NET Framework compiler and do not require a separate SDK.

## BatteryHub integration

Open **Allgemein → BatteryHub-Integration**. Select compatible settings, review the preview, stage the selection and confirm with OK or Übernehmen in the main window. The integration reads HKCU\Software\BatteryHub\Taskbar and device key corsair-bragi:0A6B. It never writes to BatteryHub. Supported mappings include display form, compatible color modes and custom color, charging animation, percentage visibility, paired warning thresholds, glow and existing PNG/ICO icon paths. Default warning thresholds are 15% red and 30% yellow. Taskbar theme color is not imported. Monitor positions, fonts, opacity and outlines remain independent. No automatic synchronization.

## Troubleshooting and limitations

- No data: check BatteryHub, the visible native HS80 tray icon and the overlay's Diagnose page. The reader matches the HS80 tooltip name and English/German charging labels; other devices, languages and future BatteryHub versions are not guaranteed.
- The overlay is a normal layered desktop window; exclusive fullscreen games, protected video, secure desktops and some compositor configurations may hide it. Borderless/windowed games are recommended. Fullscreen suppression is a foreground-window geometry heuristic, not video detection.
- Monitor changes and mixed DPI setups may require repositioning or reopening settings. Keep at least one monitor selected.
- Native WinForms theme rendering may vary by Windows build. German is the original UI language; English and ten additional AI-generated translations are available. Missing entries fall back to English. Native Windows dialogs and raw diagnostic data may remain in the system language.
- Configuration and debug.log are stored beside the executable. Logs contain local diagnostic information including tooltip text and paths; review before sharing. The log is truncated by deletion when it exceeds roughly 1 MB.
- The app is unsigned. No telemetry or network requests are implemented in the overlay itself. BatteryHub is a separate application with its own behavior.
- To uninstall, disable Windows autostart in the overlay, exit it and remove its folder (back up config.xml if desired).

## Build and verification

Start.cmd and Update.cmd use the built-in Framework64 v4.0.30319 compiler and Windows Forms, Drawing, XML and WPF UI Automation assemblies. CI validates XML catalog keys and checks compilation; it cannot validate live headset readings, monitor behavior or game compatibility. See [RELEASE.md](RELEASE.md) for the manual release gate.

Independent project; not affiliated with BatteryHub or Corsair. BatteryHub remains a separate dependency. Licensed under the [MIT License](LICENSE).

## Languages (0.4.2)

Select a language in General / Allgemein → Language / Sprache. The settings window and tray menu are rebuilt without restarting the overlay. Apply or discard pending appearance changes first. Automatic uses Windows UI culture, with English fallback. Keep the Languages folder beside the executable. German is the original language; English, French, Spanish, Italian, Portuguese, Polish, Dutch, Russian, Simplified Chinese, Japanese and Korean are AI-generated translations and may contain errors. XML catalogs use original German strings as keys. CI checks all twelve catalogs for missing, extra, duplicate and empty keys and checks source references. Native Windows dialogs and raw diagnostic values are not localized by the overlay. All 15 maintainer regression checks for v0.4.2 passed.
