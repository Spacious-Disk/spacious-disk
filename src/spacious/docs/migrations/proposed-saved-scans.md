---
title: "Migration Proposal: saved scans"
summary: "Adds one file for the last scan of each location, and one preference."
status: "accepted"
version: "0.2.0"
---
# Migration Proposal - saved scans

**Component:** spacious
**Feature:** 0000027-saved-scans
**Decision:** ADR-0028
**Destructive:** no

## Change

- A new preference, `keepResults`, with the default `true`.
- A new folder, `~/Library/Application Support/Spacious Disk/Scans`, with one binary property list for each location.

## Fields of a saved scan

| Field | Type | Meaning |
|-------|------|---------|
| `version` | Int | The format. This proposal defines 1 |
| `path` | String | The folder that the scan covered |
| `scannedAt` | Date | The end of the scan |
| `duration` | Double | The length of the scan in seconds |
| `disk` | Object or none | The name and the sizes of a whole disk |
| `skippedCount` | Int | The number of folders that refused a read |
| `skipped` | List | The paths of up to 5,000 of these folders |
| `items` | List | The tree, with each parent before its children |

Each item holds its parent, name, kind, size, item count, and two dates.

## Way back

Turn the setting off. The app moves the folder to the Trash and writes no more files. An app without this feature ignores the folder and the preference.
