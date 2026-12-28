# Changelog (0000010-smart-suggestions, 28 Dec 2026)

**Feature:** Suggest large items that people often remove
**Version:** 0.10.0
**PR:** [#10](https://github.com/Spacious-Disk/spacious-disk/pull/10). The north-star skill sets the link in its post-merge commit

## What changed

- A **Suggestions** view groups large caches, old downloads, Xcode build data, device backups, and `node_modules` folders.
- Each group has a note on what a removal means.
- The app selects nothing and removes nothing by itself.

## Why

The results ranked items by size only, so the user had to know what they could remove.

## Deviations

- The rules are stricter than the plan. A download counts as old only if nothing inside it changed, and a `node_modules` folder needs a lock file.

## Validation results

- A clean clone passes 58 of 58 tests and builds the app bundle.
- A scan of 100,000 files takes 1.4% longer.
- Nobody has seen the view. The permission check refused the script that renders it.

## Skipped phases

None
