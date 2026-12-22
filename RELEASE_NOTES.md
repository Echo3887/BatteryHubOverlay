# BatteryHub Overlay v0.4.2 — First Stable Release

Independent Windows desktop and in-game battery overlay for the Corsair HS80 RGB Wireless (non-MAX), powered by BatteryHub Taskbar.

## Highlights
- Transparent, click-through overlay with bar, ring or text-only display, charging indicator and customizable appearance.
- Single- and multi-monitor support, shared or individual positions, and optional fullscreen suppression.
- Light/dark settings interface, live preview, Windows autostart, XML configuration and diagnostics.
- Selective, read-only BatteryHub 2.9 settings import.
- Twelve offline languages, automatic Windows language detection, English fallback and live language switching without restarting the overlay.
- No additional USB polling, game injection or game hooks.

## Installation
1. Install BatteryHub Taskbar 2.9.0 and enable its notification-area icons.
2. Extract the source archive into a writable folder.
3. Run Start.cmd to compile and launch using the built-in Windows .NET Framework compiler.
4. Double-click the overlay tray icon to configure it.

Keep the Languages folder beside the executable. No separate SDK or administrator privileges are required for normal operation.

## Verification and limitations
All 15 v0.4.2 maintainer regression tests passed on Windows 11. Windows CI validates all twelve XML catalogs and compiles the source. Translations other than German are AI-generated and may contain errors. Borderless/windowed games are recommended; exclusive fullscreen and other devices are not guaranteed. The battery reader recognizes English and German charging labels.

Source-only release; no precompiled executable is included. See README.md for details.

MIT licensed. Independent project, not affiliated with Corsair or BatteryHub.
