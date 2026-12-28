# Changelog (0000015-results-scrollbars, 28 Dec 2026)

**Feature:** Keep the results inside the window
**Version:** 0.13.0
**PR:** [#14](https://github.com/Spacious-Disk/spacious-disk/pull/14). The north-star skill sets the link in its post-merge commit

## What changed

- After a scan that skips folders, the sidebar, the chart, and the lists with their scrollbars stay in the window.
- In a short window, the chart card scrolls.

## Why

The notice about skipped folders, added in 0.6.0, stretched the content to several times the window height. Everything at the edges then sat out of view.

## Deviations

None

## Validation results

- A clean clone passes 65 of 65 tests and builds the app bundle.
- A test window repeated the fault before the fix, and showed every part after it.
- Nobody has repeated the Home scan in the app itself.

## Skipped phases

None
