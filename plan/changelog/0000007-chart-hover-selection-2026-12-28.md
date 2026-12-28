# Changelog (0000007-chart-hover-selection, 28 Dec 2026)

**Feature:** Link chart segments and rows on hover
**Version:** 0.7.0
**PR:** [#7](https://github.com/Spacious-Disk/spacious-disk/pull/7). The north-star skill sets the link in its post-merge commit

## What changed

- The segment under the pointer grows, and its row in the list lights up.
- A row under the pointer highlights its segment. Small items share the grey segment.
- One click on a segment selects its row, and a double-click opens the folder.

## Why

The user could not tell which row a segment stood for without a click.

## Deviations

None

## Validation results

- A clean clone passes 38 of 38 tests and builds the app bundle.
- The angle maths matches a rendered chart at 345 of 347 points. The other two sit at an edge.
- Nobody has tried it with a real pointer.

## Skipped phases

None
