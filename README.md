# Spacious

A native macOS disk-usage analyser written in SwiftUI. It scans a folder or disk and ranks the largest folders and files, biggest first, so you can see where space could be freed.

## Requirements

- macOS 26 Tahoe (runs on macOS 15 Sequoia with a material fallback instead of Liquid Glass)
- Xcode 26 or later (needed for the macOS 26 SDK and the `glassEffect` APIs)

## Run it

- **Xcode:** open `Package.swift`, choose the *Spacious* scheme and *My Mac*, then press ⌘R
- **Terminal:** `swift run -c release`
- **Build a .app:** `./scripts/make-app.sh` creates `build/Spacious.app` (ad-hoc signed)

To scan protected folders (Mail, Safari, other users and so on) grant **Full Disk Access** to Spacious, or to Xcode/Terminal when running from there: System Settings › Privacy & Security › Full Disk Access.

## Features

- Sidebar of common locations (Home, Downloads, Documents, Desktop, Applications), Macintosh HD and any folder chosen with ⌘O
- Startup-disk capacity gauge
- Parallel scan measuring allocated size (what the disk actually uses), with live progress and Stop (⌘.)
- **Folders** view: donut chart of the top eight items plus a ranked list with proportional bars; double-click to drill in, breadcrumbs and ⌘↑ to go back
- **Largest Files** view: flat table of the biggest files anywhere in the scan
- Show in Finder, Move to Trash (⌘⌫, with optional confirmation); sizes update in place
- Results kept per location, so switching sidebar items doesn't lose a scan

## Settings (⌘,)

- **Appearance:** Automatic (default; follows System Settings), Light or Dark; applies to all windows immediately
- Confirm before Trash
- Include hidden files (on by default, as `~/Library` is often the biggest consumer)
- Treat apps and bundles as single items (like Finder)
- Items kept per folder and number of largest files kept

## Design

- Muted eight-colour palette (slate blue, sage, dusty rose, sand, lavender, teal, terracotta, olive) with lifted variants for Dark Mode; each item keeps its colour while navigating
- Liquid Glass cards on macOS 26, regular material on macOS 15
- System spring and smooth animations: donut reveal, staggered bar growth, numeric text transitions, push transitions when drilling in and out, breathing SF Symbol on the welcome screen, matched-geometry selection ring in Settings

## Project layout

```
Sources/Spacious/
├── SpaciousApp.swift        App entry, Settings scene, appearance handling
├── Model/
│   ├── FileNode.swift       Observable tree node and LargeFile
│   ├── DiskScanner.swift    Concurrent directory walker
│   └── ScanModel.swift      Per-location scan state, navigation, Trash
├── Settings/
│   ├── AppSettings.swift    Keys, Appearance, ScanOptions
│   └── SettingsView.swift   General and Scanning tabs
├── Theme/Palette.swift      Colours, backdrop, glass helpers
└── Views/                   Content, sidebar, welcome, scanning, results, chart, rows, table
```

## Known limitations

- Hard-linked files may be counted more than once (Time Machine local snapshots and purgeable space are not shown)
- Not sandboxed, so it isn't ready for the Mac App Store as-is; that would need a security-scoped bookmark flow
- No app icon is included
