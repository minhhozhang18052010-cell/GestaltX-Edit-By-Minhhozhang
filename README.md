<p align="center">
  <img src="GestaltX/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="GestaltX" width="112" height="112">
</p>

<h1 align="center">GestaltX - Edit by Minhhozhang</h1>

[![Version](https://img.shields.io/badge/version-2.1.0-blue)](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/tag/v2.1.0)
[![Platform](https://img.shields.io/badge/iOS-27.x-black?logo=apple)](#compatibility)
[![SwiftUI](https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift)](https://github.com/huamidev/GestaltX)
[![License](https://img.shields.io/badge/license-GPLv3-blue)](LICENSE)

[English](README.md) · [Tiếng Việt](README_VI.md) · [简体中文](README_ZH-CN.md) · [日本語](README_JA.md) · [한국어](README_KO.md) · [Türkçe](README_TR.md)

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

## Features Overview

### 1. Tools Tab (GestaltX Core)
- **Display** — Dynamic Island, Always-On Display, AOD Vibrancy, high-luminance AOD, AOD flipbook, HDR photo display, wallpaper parallax, Liquid Glass low-power rendering, PWM/DisplayPort flags
- **Device** — Model name, boot/shutdown chime, charge limit, tap to wake, Camera Control, Action Button, Collision SOS, Audio Mix, Spatial FaceTime audio
- **iPad** — Apple Pencil, Stage Manager capability, iPad app compatibility
- **Intelligence** — Region code, Apple Intelligence flag, on-device Siri, Audio Intelligence, Personal Translator, Photos Clean Up, Handwriting Synthesis, Hey Siri, sales-region options
- **Advanced** — Apple internal flags, InternalBuild flag, internal settings bundle, Security Research Device flag
- **Field Editor** — Read, search, add, edit, remove CacheExtra fields; local plist import/export; typed values (String, Integer, Real, Boolean, Data, Date, Array, Dictionary)
- **Changes** — Automatic reading, manual re-read, staged before/after review, verified writes, per-preset restore
- **Backups** — Automatic initial backup, backup before every write, original-value records; open, export, restore, delete
- **Logs & Respring** — Exploit-stage logs, manual NeoSpring respring

### 2. MG Control Tab
- MobileGestalt field editor with advanced plist editing
- Import/export plist files
- Restore imported plists to device
- Search and filter fields

### 3. Backups Tab
- View all backups with timestamps
- Restore any backup
- Export backup files
- Delete old backups

### 4. Facet Tab (New)
- **Wallet Card Face** — Scan Wallet cards, change card artwork, restore original
- **Custom App Icons** — Choose from Photos or app icon picker, auto-hide originals, restore layout
- **App Badges** — Set/clear badges for any app, clear all badges
- **Status Bar** — Customize carrier name, battery %, cellular bars, Wi-Fi bars, hide icons (Bluetooth, Focus, VPN, etc.), dual-SIM support
- **Camera** — Toggle hidden camera switches
- **System Tweaks** — Toggle hidden SpringBoard/global preference toggles
- **Call Recording Tones** — Silence/restore the three call-recording disclosure tones
- **Backups** — View and restore all Facet backups
- **Session Log** — View activity log with timestamps, export as file

### 5. About Tab
- Version information
- Compatibility info
- Credits and licenses
- GitHub repository link

## Usage Guide

### Getting Started

1. **Install the IPA** — Sign with your own provisioning profile (SideStore, AltStore, Sideloadly, etc.)
2. **First Launch** — The app will guide you through welcome screens
3. **Select Engine** — Go to Settings → Exploit Engine & Access Notes to choose worse_query or hotd0g (auto-fallback enabled by default)

### GestaltX Core Features

#### Display Settings
- Navigate to **Tools → Display**
- Toggle presets for Dynamic Island, AOD, HDR, etc.
- Changes are staged — review before applying
- Use **Revert** to restore original values

#### Device Settings
- Navigate to **Tools → Device**
- Modify model name, chimes, charge limit, etc.
- Each preset has detailed descriptions

#### iPad Settings
- Navigate to **Tools → iPad** (iPad only)
- Configure Apple Pencil, Stage Manager, etc.

#### Intelligence Settings
- Navigate to **Tools → Intelligence**
- Enable Apple Intelligence flags, region codes, Siri options
- Note: Results depend on device and OS version

#### Advanced Settings
- Navigate to **Tools → Advanced**
- Enable internal flags with explicit confirmation
- Security Research Device flag for testing

#### Field Editor (MG Control)
- Navigate to **MG Control**
- View all MobileGestalt fields
- Search by key name
- Add, edit, delete fields
- Import/export plist files

#### Backups
- Navigate to **Backups**
- All changes are auto-backed up before writing
- Restore any backup to revert changes
- Export backups for safekeeping

#### Logs & Respring
- Navigate to **Settings → Logs**
- View exploit-stage logs
- Use **NeoSpring** for manual respring after changes

### Facet Tools

#### Wallet Card Face
1. Navigate to **Facet → Wallet Card Face**
2. Scan Wallet cards (may take a few seconds)
3. Select a card to change
4. Choose a new image (from Photos or custom)
5. Crop/preview, then Apply
6. Force-quit Wallet and reopen to see changes
7. To restore: Select backup in **Facet → Backups** → Restore

#### Custom App Icons
1. Navigate to **Facet → Custom App Icons**
2. Choose "Add Custom Icon"
3. Select app from Home Screen or enter Bundle ID
4. Choose icon image (from Photos)
5. Crop & preview, then Apply
6. Refresh SpringBoard to see changes
7. To restore: Select backup → Restore, or "Restore All & Original Layout"

#### App Badges
1. Navigate to **Facet → App Badges**
2. Enter Bundle ID of target app
3. Enter badge number or text
4. Apply
5. To clear all: "Clear All App Badges"
6. Refresh SpringBoard to apply

#### Status Bar
1. Navigate to **Facet → Status Bar**
2. Enable overrides:
   - Carrier name/text (dual-SIM support)
   - Battery percentage
   - Cellular bars
   - Wi-Fi bars
   - Hide icons (Bluetooth, Focus, VPN, Location, etc.)
3. Enter values for each enabled override
4. Apply → Refresh SpringBoard
5. To restore: "Restore Original Status Bar"

#### Camera
1. Navigate to **Facet → Camera**
2. Toggle hidden camera switches
3. Apply → Refresh SpringBoard

#### System Tweaks
1. Navigate to **Facet → System Tweaks**
2. Toggle hidden preference toggles for SpringBoard and global preferences
3. Apply → Refresh SpringBoard
4. Note: Some changes require reboot without respringing (cfprefsd behavior)

#### Call Recording Tones
1. Navigate to **Facet → Call Recording Tones**
2. Check current state (Default disclosure beeps play / Recording beeps are off)
3. Click "Silence recording tones" to disable
4. Click "Restore original tones" to re-enable
5. Optionally lock tone files to prevent system changes

#### Facet Backups
1. Navigate to **Facet → Backups**
2. View all backups with timestamps and types
3. Select a backup → Restore
4. Delete old backups if needed

#### Session Log
1. Navigate to **Facet → Session Log**
2. View all activities with timestamps
3. Export log as file for debugging
4. Clear log if needed

### Exploit Engine Configuration

#### worse_query
- Requires App Group entitlement in signing profile
- Best for iOS 26/27
- Can access SystemGroup containers
- Used for MobileGestalt and system settings

#### hotd0g
- No App Group required
- Works with bundle ID matching (for XPC connection)
- Can access `/private/var/mobile/Containers`, `/Media`, `/Library`
- May not reach SystemGroup on some devices — automatic fallback to worse_query handles this
- Used exclusively by Facet tools

#### Hybrid Mode (Default)
- Selected engine runs first
- If it fails, automatically tries the other engine
- Only shows error if both fail
- Best of both worlds — no manual switching needed for most operations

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
|| Tiếng Việt — Vietnamese | `vi` |
|| 简体中文 — Simplified Chinese | `zh-Hans` |
|| 繁體中文（台灣）— Traditional Chinese (Taiwan) | `zh-Hant-TW` |
|| 繁體中文（香港）— Traditional Chinese (Hong Kong) | `zh-Hant-HK` |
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
