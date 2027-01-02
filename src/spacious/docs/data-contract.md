---
title: "Data Contract: Spacious Disk"
summary: "Defines the preferences and the saved scans that the app stores."
status: "active"
version: "0.8.0"
---
# Data Contract - Spacious Disk

**Component:** spacious
**Feature:** 0000002-component-docs
**Owner:** spacious
**Schema Version:** 0.8.0

The app stores eleven preferences in `UserDefaults`. `SettingsKey` in `AppSettings.swift` names each key. The app also keeps the last scan and up to 10 earlier ones of each location in files.

## Preferences

| Key | Type | Nullable | Default | Allowed values |
|-----|------|----------|---------|----------------|
| `appearance` | String | yes | `system` | `system`, `light`, `dark` |
| `confirmTrash` | Bool | yes | `true` | `true`, `false` |
| `keepResults` | Bool | yes | `true` | `true`, `false` |
| `includeHidden` | Bool | yes | `true` | `true`, `false` |
| `packagesAsFiles` | Bool | yes | `true` | `true`, `false` |
| `childLimit` | Int | yes | `250` | 100, 250, 500, 1000 |
| `largestFilesLimit` | Int | yes | `200` | 100, 200, 500, 1000 |
| `lowSpaceLimit` | Int | yes | `10` | 0 for never, or 5, 10, 20, 50, 100 (GB) |
| `notifyLowSpace` | Bool | yes | `false` | `true`, `false` |
| `exclusions` | String | yes | `""` | One rule on each line: a path, or a name with `*` and `?` |
| `folderStyle` | String | yes | `list` | `list`, `treemap`, `details` |

A key stays absent until the user changes its setting. The app then uses the default.

## Saved scans

`ScanStore` writes one binary property list for each location to `~/Library/Application Support/Spacious Disk/Scans`. The name of the file is a SHA-256 digest of the path. `SavedScan` defines the fields, and the [migration proposal](migrations/proposed-saved-scans.md) lists them.

- `History` holds a folder for each location, with up to 10 scans and an index. A full history overwrites the scan whose neighbours are closest in time.
- The folder has the mode `0700`, and each file has the mode `0600`.
- A file holds no item under 1 MB. The aggregate entry of the folder holds the sum.
- The app ignores a file with another `version`, and a file that it can not read.
- The app saves no scan of a path under `/Volumes`.
- If `keepResults` goes off, the app moves the folder to the Trash.

## Invariants

- Only this component reads or writes these keys.
- `SettingsView.swift` and `ScanOptions` use the same default for each scan preference.
- The app treats an unknown `appearance` value as `system`.
- The scan preferences apply to the next scan. They never change a finished one.

## Migration History

| ID | Version | Description | Status | Destructive |
|----|---------|------------|--------|------------|
| M-001 | 0.1.0 | Initial preferences | applied | no |
| M-002 | 0.2.0 | `keepResults` and the saved scans | applied | no |
| M-003 | 0.3.0 | `folderStyle`, the style of the Folders view | applied | no |
| M-004 | 0.4.0 | `statistics`, an optional field in a saved scan | applied | no |
| M-005 | 0.5.0 | `details`, one more value for `folderStyle` | applied | no |
| M-006 | 0.6.0 | `History`, up to 10 earlier scans of each location | applied | no |
| M-007 | 0.7.0 | `exclusions`, and `excluded` in a saved scan | applied | no |
| M-008 | 0.8.0 | `lowSpaceLimit` and `notifyLowSpace` | applied | no |
