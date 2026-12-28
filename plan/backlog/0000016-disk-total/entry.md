---
title: "Backlog Entry: 0000016 - disk-total"
summary: "A disk scan shows only the files it found, so its total is lower than the used space on the disk."
status: "open"
priority: "high"
theme: "disk-totals"
---
# Backlog Entry: 0000016 - disk-total

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-12-28

---

## Problem

The total for a disk is wrong. The app adds up the files that the scan found and ignores everything else. The human expects the app to start from the disk size and the free space. The app must account for all the rest, even if it can't say what the space holds.

What the code does now:

- `ScanModel` in `src/spacious/Model/ScanModel.swift` takes its total from `result.node`, which holds only the scanned files.
- `ChartSlices` draws its segments from the same total, so the chart and the percentages leave out the missing space.
- `SkippedFoldersNotice` gives a count of the folders that the scan couldn't read. It gives no size.
- `VolumeInfo` already reads the disk size and the free space, but only the sidebar gauge uses it.

Space that a scan can miss includes:

- folders that macOS doesn't let the app read
- hidden files, if the setting leaves them out
- Time Machine local snapshots
- other volumes that share the same disk space, such as the one for virtual memory

## Suggested Action

Use two terms in the app, as the human decided on 2026-12-28:

- **Used:** the disk space that holds files.
- **Available:** the disk space that holds none.

The two always add up to the disk size. For a scan of a whole disk, set the total to **Used**, which is the disk size minus **Available**. Show the difference between that total and the scanned files as its own item, for example **Unknown or not readable**. Put it in the chart, the list, and the percentages. The scanned items and the unknown item must add up to **Used**.

Points for the design to settle:

- **Source of Available:** `VolumeInfo` reads `volumeAvailableCapacityForImportantUsage`, which also counts files that macOS can clear. Those files still take up space, so they belong in **Used**. Read `volumeAvailableCapacity` instead, for the gauge and the total. Finder may then show a higher available figure than the app.
- **Folder scans:** the disk size says nothing about the true size of one folder. A folder scan keeps its own total and says that it is incomplete if the scan skipped anything.
- **Actions:** the unknown item has no path, so it needs no **Open**, **Show in Finder**, or **Move to Trash**.
- **Negative difference:** files change during a scan, and copies can share space on the disk. The scanned total can then be higher than the used space.

## Why Deferred

The human asked for this change after the last feature shipped. No feature run is active, and the north star has the status `achieved`.
