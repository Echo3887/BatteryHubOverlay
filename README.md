# BatteryHub Overlay

Independent Windows overlay for the Corsair HS80 RGB Wireless using BatteryHub Taskbar native notification-area icons via Windows UI Automation. No additional USB polling.

## v0.1.3

Per-pixel alpha transparency, configurable outline (black, 0.5 px, 100% by default), battery percentage, charging indicator and bar. Windows runtime testing of v0.1.3 is pending.

## Build and run

Install BatteryHub Taskbar and enable native notification-area icons. Keep the headset icon visible. Run `Start.cmd` from the repository folder on Windows with .NET Framework 4.x. The script compiles and launches the overlay. Exit the overlay before running `Update.cmd` to rebuild. Settings, positioning, autostart and diagnostics are available through the tray menu.

BatteryHub: https://github.com/ferloom/Wireless-Device-Battery-Monitor
