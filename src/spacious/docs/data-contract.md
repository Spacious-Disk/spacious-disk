---
title: "Data Contract: Spacious Disk"
summary: "Defines the preferences that the app stores."
status: "active"
version: "0.1.0"
---
# Data Contract - Spacious Disk

**Component:** spacious
**Feature:** 0000002-component-docs
**Owner:** spacious
**Schema Version:** 0.1.0

The app stores six preferences in `UserDefaults`. `SettingsKey` in `AppSettings.swift` names each key. The app keeps scan results in memory and never writes them to disk.

## Preferences

| Key | Type | Nullable | Default | Allowed values |
|-----|------|----------|---------|----------------|
| `appearance` | String | yes | `system` | `system`, `light`, `dark` |
| `confirmTrash` | Bool | yes | `true` | `true`, `false` |
| `includeHidden` | Bool | yes | `true` | `true`, `false` |
| `packagesAsFiles` | Bool | yes | `true` | `true`, `false` |
| `childLimit` | Int | yes | `250` | 100, 250, 500, 1000 |
| `largestFilesLimit` | Int | yes | `200` | 100, 200, 500, 1000 |

A key stays absent until the user changes its setting. The app then uses the default.

## Invariants

- Only this component reads or writes these keys.
- `SettingsView.swift` and `ScanOptions` use the same default for each scan preference.
- The app treats an unknown `appearance` value as `system`.
- The scan preferences apply to the next scan. They never change a finished one.

## Migration History

| ID | Version | Description | Status | Destructive |
|----|---------|------------|--------|------------|
| M-001 | 0.1.0 | Initial preferences | applied | no |
