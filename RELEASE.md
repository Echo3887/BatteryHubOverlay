# v0.4.2 release preparation

## Release gate

- [x] Maintainer reported 21/21 successful v0.4.0 manual tests, including compilation, import, persistence, themes and overlay operation.
- [x] Document installation, features, privacy and limitations.
- [ ] Verify a successful Windows CI run for the release commit.
- [x] MIT license selected and added.
- [ ] Optional: add maintainer-approved screenshots with personal paths redacted.
- [ ] Create tag v0.4.2 and publish GitHub release after review.

## Static review findings / follow-up

The tested application source is intentionally unchanged for this documentation release preparation. The review is not a security audit.

- Startup XML loading does not use the same explicit validation and hardened XML reader as manual import. Consider validating on startup and recovering from invalid local configuration.
- UI Automation searches the primary taskbar subtree and uses a device-specific tooltip regex. Other devices/locales and future BatteryHub versions need explicit testing.
- Fullscreen detection uses foreground window bounds, not actual exclusive fullscreen or video state.
- Settings UI and rendering are in one compilation unit; future refactoring should preserve the C# compiler workflow.
- Debug log records tooltip changes and errors and deletes the file after approximately 1 MB. Avoid sharing logs without reviewing them.
- MIT license added after review.

## Suggested release notes

First public release of BatteryHub Overlay: transparent configurable HS80 battery overlay, multi-monitor positioning, dark/light settings, XML configuration and selective BatteryHub 2.9 import. Tested on Windows 11 with BatteryHub Taskbar 2.9.0. Source build via Start.cmd; no additional USB polling or game injection. See README for requirements and limitations.

CI is a compile gate, not a hardware or graphical test. Publish source archives only unless a binary has been built and verified. Do not include config.xml, debug.log or personal paths.

## 0.4.1 follow-up
Maintainer reported 13/13 successful v0.4.1 tests and 15/15 successful v0.4.2 tests, including compilation, live language switching, settings and tray localization, pending changes, persistence, automatic language detection, AI notice, all twelve language layouts, diagnostics, BatteryHub import, monitor positions, continuous battery readings and in-game operation. Windows CI run 51112177357 passed for the complete source and catalogs. Final documentation commit CI and publication remain separate release gates.
