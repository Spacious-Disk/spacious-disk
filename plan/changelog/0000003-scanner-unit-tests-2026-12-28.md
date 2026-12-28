# Changelog (0000003-scanner-unit-tests, 28 Dec 2026)

**Feature:** Test the scanner and removal
**Version:** 0.3.0
**PR:** [#3](https://github.com/Spacious-Disk/spacious-disk/pull/3). The north-star skill sets the link in its post-merge commit

## What changed

- `swift test` runs 20 unit tests for the scan and for removals.
- After a removal, each folder above the item shows the right size and count.
- A removal from the **Largest Files** view also shrinks the "smaller items" entry that held the file.
- A folder that shrinks moves down the ranking.
- A new CI job builds and tests the app on macOS.

## Why

No test guarded the scan, and CI could not build the app. The first tests also showed wrong counts after a removal.

## Deviations

- The agent added the new ranking after a reviewer found the fault.

## Validation results

- A clean clone passes 20 of 20 tests and builds the app bundle with no warnings.
- The removal tests failed on the old code.

## Skipped phases

None
