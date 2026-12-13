<p align="center">
  <img src="GestaltX/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="GestaltX" width="112" height="112">
</p>

<h1 align="center">GestaltX - Edit by Minhhozhang</h1>

[![Version](https://img.shields.io/badge/version-2.1.0-blue)](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/tag/v2.1.0)
[![Platform](https://img.shields.io/badge/iOS-27.x-black?logo=apple)](#compatibility)
[![SwiftUI](https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift)](https://github.com/huamidev/GestaltX)
[![License](https://img.shields.io/badge/license-GPLv3-blue)](LICENSE)

[English](README.md) · [简体中文](README_ZH-CN.md) · [日本語](README_JA.md) · [한국어](README_KO.md) · [Türkçe](README_TR.md)

A modified version of GestaltX by [Minhhozhang](https://github.com/minhhozhang18052010-cell), based on the original by [huamidev](https://github.com/huamidev). This version includes bug fixes, additional features, and full Vietnamese localization.

## What's New in This Version

### Hybrid Exploit Engine
- **Switch between worse_query and hotd0g** sandbox escapes
- Automatic fallback: if the selected engine cannot reach a path, GestaltX automatically tries the other one
- hotd0g-only access for Facet tools (no App Group required)
- Engine selection saved in settings

### Facet Tools (New Tab)
- **Wallet Card Face** — Replace Apple Pay/Wallet card artwork
- **Custom App Icons** — Change app icons with auto-hide original layout
- **App Badges** — Customize or clear Home Screen red badges
- **Status Bar** — Override carrier name, battery percentage, cellular bars, dual-SIM indicators
- **Camera** — Hidden camera switches
- **System Tweaks** — Hidden preference toggles for SpringBoard and global preferences
- **Call Recording Tones** — Silence disclosure beeps
- **Backups** — Full backup history with restore capability
- **Session Log** — Activity log with export functionality

### Vietnamese Localization
- Full Vietnamese support throughout the app
- All 11 languages included: English, Vietnamese, Simplified Chinese, Traditional Chinese (Taiwan/Hong Kong), Russian, Persian, Korean, Spanish, Japanese, Turkish

### Credits
- Developed by [huamidev](https://github.com/huamidev) & [Minhhozhang](https://github.com/minhhozhang18052010-cell)
- Facet tools adapted from huamidev's Facet project
- Vietnamese localization and hotd0g integration by Minhhozhang

## Original Features

The original GestaltX features are preserved:

|| Category | Presets and tools |
|| --- | --- |
|| Display | Dynamic Island capability and layout, Always-On Display, AOD Vibrancy, high-luminance AOD, AOD flipbook, HDR photo display, wallpaper parallax, Liquid Glass low-power rendering, experimental PWM and DisplayPort flags |
|| Device | Model name, boot/shutdown chime, charge limit, tap to wake, Camera Control settings, Action Button settings, Collision SOS, Audio Mix, Spatial FaceTime audio |
|| iPad | Apple Pencil settings, Stage Manager capability, iPad app compatibility |
|| Intelligence | Independent region-code options, Apple Intelligence capability flag, on-device Siri, Audio Intelligence, Personal Translator, Photos Clean Up, Handwriting Synthesis, always-listening Hey Siri, and sales-region options for activation attempts on China-mainland devices |
|| Advanced | Apple internal feature flags, the system-wide InternalBuild flag with explicit enable confirmation, internal settings bundle, Security Research Device flag |
|| Field editor | Read, search, add, edit, and remove `CacheExtra` fields; local plist import/export; String, Integer, Real, Boolean, Data, Date, Array, and Dictionary values |
|| Changes | Automatic reading and manual re-read, staged before/after review, verified writes, per-preset restore |
|| Backups | Automatic initial backup before device editing, backup before every write, original-value records; open, export, restore, and delete |
|| Logs & respring | Actual exploit-stage logs and manual NeoSpring respring |

## Compatibility

Supports **iOS / iPadOS 27.x**. **iOS / iPadOS 26.x is not supported for on-device MobileGestalt access.** Powered by [worse_query](https://github.com/forcequitOS/worse_query) and [hotd0g](https://github.com/lostfnm/hotd0g). SystemGroup access requires iOS 27; available features depend on the device and OS. Local plist editing is also supported.

### Exploit Engine Notes
- **worse_query**: Requires App Group entitlement; best on iOS 26/27
- **hotd0g**: No App Group required; reads/writes `/private/var/mobile/Containers`, `/Media`, `/Library`; may not reach SystemGroup on some devices (automatic fallback to worse_query handles this)
- **hotd0g requires matching bundle ID** for XPC connection to siriactionsd

Signing requires a certificate and provisioning profile with at least one usable App Group. Sign the app and its embedded share extension with at least one **common App Group**, and keep the extension when re-signing. Both processes detect their actual signed App Groups at runtime. Distributed IPAs carry ad-hoc signatures with these entitlements embedded so SideStore and AltStore can detect them when re-signing; they are not signed with a developer certificate.

## Download

Download the IPA from [Releases](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/latest).
Some users report incomplete downloads with Safari on iOS 27. If the file is
reported as damaged or cannot be extracted, download it again; several attempts
may be needed. Try another browser if it persists. The cause has not been confirmed.

## Import a plist

In Files or another app, select a MobileGestalt plist, tap **Share**, and choose **GestaltX**. The share extension reads the supplied file and hands it to the app through the shared App Group. Return to GestaltX if it does not open automatically. The app checks a device-bound proof from a GestaltX export, or at least two unique identifiers obtained from this device, then asks you to confirm the import. Files that cannot be verified are rejected. Previously imported files are never used as the reference for device identity.

Some original plists contain no unique device identifiers. Export a copy from GestaltX on this device first: its verification key stays in the device-only Keychain and is never included in the file.

Shared files are checked at launch and on return to the foreground. Pending edits are preserved until you save or discard them. Confirmed imports open as local documents. **MG Control** supports adding, editing, renaming and deleting typed keys and values. Use **Restore Imported Plist** to restore a verified file to this device; restoration requires a matching system cache layout and an additional confirmation, backs up the current file, and verifies the write. Restart the device afterward.

## Language Support

GestaltX follows your iOS language settings, with English as the default and fallback. Persian includes right-to-left layout support.

|| Language | Locale |
|| --- | --- |
|| English | `en` |
|| 简体中文 — Simplified Chinese | `zh-Hans` |
|| 繁體中文（台灣）— Traditional Chinese (Taiwan) | `zh-Hant-TW` |
|| 繁體中文（香港）— Traditional Chinese (Hong Kong) | `zh-Hant-HK` |
|| Tiếng Việt — Vietnamese | `vi` |
|| Русский — Russian | `ru` |
|| فارسی — Persian | `fa` |
|| 한국어 — Korean | `ko` |
|| Español — Spanish | `es` |
|| 日本語 — Japanese | `ja` |
|| Türkçe — Turkish | `tr` |

## Credits

### Original GestaltX
- [huamidev](https://github.com/huamidev) — Original GestaltX developer
- [forcequitOS / Taj C — worse_query](https://github.com/forcequitOS/worse_query)
- [neonmodder123](https://github.com/neonmodder123)
- [skadz108](https://github.com/skadz108)
- [rooootdev — NeoSpring](https://github.com/rooootdev/neospring)
- [Nouvborne — Ketamine](https://github.com/Nouvborne/Ketamine)
- [PoomSmart — MGKeys](https://github.com/PoomSmart/MGKeys)
- [leminlimez — Nugget](https://github.com/leminlimez/Nugget)
- [rooootdev — mond](https://github.com/rooootdev/mond)
- [frs0n — GestaltEdit](https://github.com/frs0n/GestaltEdit)

### Facet Tools
- [huamidev](https://github.com/huamidev) — Facet project
- Facet tools adapted and integrated by [Minhhozhang](https://github.com/minhhozhang18052010-cell)

### This Version
- [Minhhozhang](https://github.com/minhhozhang18052010-cell) — Vietnamese localization, hotd0g integration, hybrid engine, Facet integration

## Disclaimer

For security research and educational purposes only. Use only on devices you own or are authorized to manage.

Back up your data before making changes. Modifying MobileGestalt may cause system instability or require a device restore. You are responsible for the changes you apply and the resulting risks.

## License

[GNU GPL v3](LICENSE) · Copyright © 2026 huamidev & Minhhozhang.

This is a modified version of GestaltX. The original project is available at [huamidev/GestaltX](https://github.com/huamidev/GestaltX).
