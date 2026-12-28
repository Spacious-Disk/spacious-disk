# Changelog (0000006-skipped-folder-count, 28 Dec 2026)

**Feature:** Count the folders that a scan can't read
**Version:** 0.6.0
**PR:** [#6](https://github.com/Spacious-Disk/spacious-disk/pull/6). The north-star skill sets the link in its post-merge commit

## What changed

- The results show how many folders the scan could not read.
- The notice has a button that opens the Full Disk Access settings.

## Why

The scan treated a folder that it could not read as empty. A total could be too low with no sign of it.

## Deviations

None

## Validation results

- A clean clone passes 33 of 33 tests and builds the app bundle.
- Nobody has looked at the notice in the running app.

## Skipped phases

None
