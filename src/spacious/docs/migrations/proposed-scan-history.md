---
title: "Migration: Scan history"
summary: "`History`, up to 10 earlier scans of each location."
status: "accepted"
---
# Migration - Scan history

**Feature:** 0000035-scan-history
**Schema version:** 0.5.0 to 0.6.0
**Destructive:** no
**Decided by:** agent

## Change

The folder of the saved scans gets a folder `History`. It holds one folder for each location, with these files:

- `0.plist` to `9.plist`, each with one `SavedScan`
- `index.plist`, a list of `Entry` values with `slot`, `date`, `size`, and `itemCount`

## Effect on stored data

No stored field changes. The history starts with the next scan.

## Privacy

The history holds the same fields as the last scan, in files that only the user account can open. The setting `keepResults` covers both.

## Rollback

Move the folder `History` to the Trash. Older versions ignore it.
