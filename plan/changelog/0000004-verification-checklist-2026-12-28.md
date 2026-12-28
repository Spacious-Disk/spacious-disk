# Changelog (0000004-verification-checklist, 28 Dec 2026)

**Feature:** Pass the verification checklist
**Version:** 0.4.0
**PR:** [#4](https://github.com/Spacious-Disk/spacious-disk/pull/4). The north-star skill sets the link in its post-merge commit

## What changed

- Nine new tests cover scans, navigation, and removals in `ScanModel`.
- A test can replace the move to the Trash, so no test fills the real Trash.
- The app no longer shows old counts for a moment after a cancelled scan.
- `HANDOFF.md` section 8 lists 8 checks with evidence and 11 checks that need a person.

## Why

Nobody had worked through the checklist. The owner can now see what works and what still needs a look.

## Deviations

- The `⌘⌫` check moved to feature 0000011, because it needs a real key press.

## Validation results

- A clean clone passes 29 of 29 tests and builds the app bundle with no warnings.
- A scan of 100,000 files takes about 0.2 s and peaks at 122 MB.

## Skipped phases

None
