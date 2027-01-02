---
title: "Roadmap"
north-star: "plan/north-star.md"
---
# Roadmap

> The agent writes this file from `plan/north-star.md` and keeps it current. The human may read it, reorder rows, or drop rows at any time. The agent reads it again before each feature pick.

## Features

Status takes `planned`, `active`, `shipped`, or `dropped`. The agent picks the first `planned` row in order.

| Order | Feature id | Title | Outcome towards the north star | Status | PR |
|-------|-----------|-------|-------------------------------|--------|----|
| 1 | 0000001-build-and-run | Build and run the app | The app compiles, launches, and scans a folder | shipped | [#1](https://github.com/Spacious-Disk/spacious-disk/pull/1) |
| 2 | 0000002-component-docs | Add the component manifest and docs | `src/spacious` has a `component.yml` and docs that match the code | shipped | [#2](https://github.com/Spacious-Disk/spacious-disk/pull/2) |
| 3 | 0000003-scanner-unit-tests | Test the scanner and removal | `swift test` covers `DiskScanner` and `FileNode.applyRemoval` on temporary folders | shipped | [#3](https://github.com/Spacious-Disk/spacious-disk/pull/3) |
| 4 | 0000004-verification-checklist | Pass the verification checklist | Each section 8 check passes with evidence, or the report lists it as open for the human | shipped | [#4](https://github.com/Spacious-Disk/spacious-disk/pull/4) |
| 5 | 0000005-app-project-and-icon | Add the app project and icon | The bundle has an icon, entitlements, and a proper bundle ID | shipped | [#5](https://github.com/Spacious-Disk/spacious-disk/pull/5) |
| 6 | 0000006-skipped-folder-count | Count skipped folders | The results show how many folders the scan could not read, and how to grant access | shipped | [#6](https://github.com/Spacious-Disk/spacious-disk/pull/6) |
| 7 | 0000007-chart-hover-selection | Select chart segments on hover | Hovering over a segment highlights its row | shipped | [#7](https://github.com/Spacious-Disk/spacious-disk/pull/7) |
| 8 | 0000008-quick-look | Preview files with Quick Look | The spacebar previews the selected file | shipped | [#8](https://github.com/Spacious-Disk/spacious-disk/pull/8) |
| 9 | 0000009-hard-link-dedup | Count hard links once | Totals count each hard-linked file once | shipped | [#9](https://github.com/Spacious-Disk/spacious-disk/pull/9) |
| 10 | 0000010-smart-suggestions | Suggest space to free | A panel lists caches, old downloads, and other common large items | shipped | [#10](https://github.com/Spacious-Disk/spacious-disk/pull/10) |
| 11 | 0000011-menu-commands | Add menu commands | The File and View menus drive scanning and view switching | shipped | [#11](https://github.com/Spacious-Disk/spacious-disk/pull/11) |
| 12 | 0000012-reduce-motion | Support Reduce Motion | The app drops staggered and push animations when the system asks | shipped | [#12](https://github.com/Spacious-Disk/spacious-disk/pull/12) |
| 13 | 0000015-results-scrollbars | Keep the results inside the window | The sidebar, the chart, and each list with its scrollbar stay visible | shipped | [#14](https://github.com/Spacious-Disk/spacious-disk/pull/14) |
| 14 | 0000016-disk-total | Account for the whole disk | A disk scan shows Used and Available, and an item for the space it can't identify | shipped | [#15](https://github.com/Spacious-Disk/spacious-disk/pull/15) |
| 15 | 0000017-root-alias | Count the startup disk once | A scan of Macintosh HD skips the second name of the disk, so the total matches Used | shipped | [#17](https://github.com/Spacious-Disk/spacious-disk/pull/17) |
| 16 | 0000018-scan-memory | Lower the memory use of large scans | A scan of Macintosh HD uses less than half the memory it used before | shipped | [#19](https://github.com/Spacious-Disk/spacious-disk/pull/19) |
| 17 | 0000019-system-volumes | Name the space of the macOS volumes | A scan of Macintosh HD shows the macOS system volumes apart from the space it can't identify | shipped | [#21](https://github.com/Spacious-Disk/spacious-disk/pull/21) |
| 18 | 0000020-disk-first | Start on the startup disk | The app opens on the startup disk, and the sidebar lists it first | shipped | [#23](https://github.com/Spacious-Disk/spacious-disk/pull/23) |
| 19 | 0000021-skipped-folders | List the skipped folders | The results name the folders that the scan could not read | shipped | [#24](https://github.com/Spacious-Disk/spacious-disk/pull/24) |
| 20 | 0000022-reuse-scan | Reuse a disk scan for its folders | After a disk scan, Home and the other locations show results at once | shipped | [#25](https://github.com/Spacious-Disk/spacious-disk/pull/25) |
| 21 | 0000023-scan-progress | Show how far a scan is | A disk scan shows an approximate percentage | shipped | [#26](https://github.com/Spacious-Disk/spacious-disk/pull/26) |
| 22 | 0000024-trash-size | Show what the Trash holds | The results show the size of the Trash and open it in Finder | shipped | [#27](https://github.com/Spacious-Disk/spacious-disk/pull/27) |
| 23 | 0000025-external-disks | List external disks | The sidebar lists each connected disk | shipped | [#28](https://github.com/Spacious-Disk/spacious-disk/pull/28) |
| 24 | 0000026-file-filter | Filter the largest files | The user finds large files by name, kind, and age | shipped | [#29](https://github.com/Spacious-Disk/spacious-disk/pull/29) |
| 25 | 0000027-saved-scans | Remember the last scan | Results survive a restart, and a new scan shows what changed | shipped | [#30](https://github.com/Spacious-Disk/spacious-disk/pull/30) |
| 26 | 0000028-progress-finish | Finish the progress ring | The ring of a scan ends full and never spins again | shipped | [#31](https://github.com/Spacious-Disk/spacious-disk/pull/31) |
| 27 | 0000029-treemap | Show folders as a treemap | The Folders view draws nested folders as areas that match their size | shipped | [#33](https://github.com/Spacious-Disk/spacious-disk/pull/33) |
| 28 | 0000030-statistics | Break a scan down by type and age | A view shows the space of each kind, extension, and age group over every file | shipped | [#34](https://github.com/Spacious-Disk/spacious-disk/pull/34) |
| 29 | 0000031-scan-search | Search the whole scan | The user finds files and folders by name, pattern, size, kind, and age | shipped | [#35](https://github.com/Spacious-Disk/spacious-disk/pull/35) |
| 30 | 0000032-duplicates | Find duplicate files | The app lists files with the same content and moves the extra copies to the Trash | shipped | [#36](https://github.com/Spacious-Disk/spacious-disk/pull/36) |
| 31 | 0000033-details-tree | Show a details tree | An expandable table shows size, share, items, and dates at every level | shipped | [#37](https://github.com/Spacious-Disk/spacious-disk/pull/37) |
| 32 | 0000034-exports | Export a report | The user saves a scan as CSV, HTML, or PDF | shipped | [#38](https://github.com/Spacious-Disk/spacious-disk/pull/38) |
| 33 | 0000035-scan-history | Compare with an older scan | The app keeps several scans of a location and compares any of them | shipped | [#39](https://github.com/Spacious-Disk/spacious-disk/pull/39) |
| 34 | 0000036-exclusions | Leave folders out of a scan | The user lists folders and name patterns that a scan skips | shipped | [#40](https://github.com/Spacious-Disk/spacious-disk/pull/40) |
| 35 | 0000037-command-line | Scan from the command line | A command scans a folder and writes a report, so macOS can run it on a schedule | shipped | [#41](https://github.com/Spacious-Disk/spacious-disk/pull/41) |
| 36 | 0000038-space-alert | Warn about low space | A notice appears when a disk has little space left | shipped | [#42](https://github.com/Spacious-Disk/spacious-disk/pull/42) |
| 37 | 0000039-review-fixes | Fix what a review found | Each command acts on what the user sees, and each result is right | shipped | [#43](https://github.com/Spacious-Disk/spacious-disk/pull/43) |

## Change log

One line per change to the table after the first commit: `{ISO-8601 time}: {change} ({reason})`.

- 2026-12-27T17:12:04Z: roadmap written from the north star.
- 2026-12-27T17:13:17Z: 0000001-build-and-run set to active (first planned row).
- 2026-12-27T17:49:01Z: 0000001-build-and-run set to shipped (PR 1 squashed into main).
- 2026-12-27T17:49:08Z: 0000002-component-docs set to active (first planned row).
- 2026-12-28T01:31:49Z: 0000002-component-docs set to shipped (PR 2 squashed into main).
- 2026-12-28T01:31:50Z: 0000003-scanner-unit-tests set to active (first planned row).
- 2026-12-28T02:19:54Z: 0000003-scanner-unit-tests set to shipped (PR 3 squashed into main).
- 2026-12-28T02:19:55Z: 0000004-verification-checklist set to active (first planned row).
- 2026-12-28T02:38:25Z: 0000004-verification-checklist set to shipped (PR 4 squashed into main).
- 2026-12-28T02:38:25Z: 0000005-app-project-and-icon set to active (first planned row).
- 2026-12-28T02:46:47Z: 0000005-app-project-and-icon set to shipped (PR 5 squashed into main).
- 2026-12-28T02:46:48Z: 0000006-skipped-folder-count set to active (first planned row).
- 2026-12-28T02:55:32Z: 0000006-skipped-folder-count set to shipped (PR 6 squashed into main).
- 2026-12-28T02:55:32Z: 0000007-chart-hover-selection set to active (first planned row).
- 2026-12-28T03:03:53Z: 0000007-chart-hover-selection set to shipped (PR 7 squashed into main).
- 2026-12-28T03:03:54Z: 0000008-quick-look set to active (first planned row).
- 2026-12-28T03:10:38Z: 0000008-quick-look set to shipped (PR 8 squashed into main).
- 2026-12-28T03:10:39Z: 0000009-hard-link-dedup set to active (first planned row).
- 2026-12-28T03:22:36Z: 0000009-hard-link-dedup set to shipped (PR 9 squashed into main).
- 2026-12-28T03:22:36Z: 0000010-smart-suggestions set to active (first planned row).
- 2026-12-28T03:50:20Z: 0000010-smart-suggestions set to shipped (PR 10 squashed into main).
- 2026-12-28T03:50:21Z: 0000011-menu-commands set to active (first planned row).
- 2026-12-28T04:11:05Z: 0000011-menu-commands set to shipped (PR 11 squashed into main).
- 2026-12-28T04:11:06Z: 0000012-reduce-motion set to active (first planned row).
- 2026-12-28T04:21:23Z: 0000012-reduce-motion set to shipped (PR 12 squashed into main).
- 2026-12-28T05:26:44Z: 0000015-results-scrollbars and 0000016-disk-total added (the human asked for every backlog entry).
- 2026-12-28T05:27:29Z: 0000015-results-scrollbars set to active (first planned row).
- 2026-12-28T05:41:37Z: 0000015-results-scrollbars set to shipped (PR 14 squashed into main).
- 2026-12-28T05:41:37Z: 0000016-disk-total set to active (first planned row).
- 2026-12-28T05:53:33Z: 0000016-disk-total set to shipped (PR 15 squashed into main).
- 2027-01-01T10:19:09Z: 0000017-root-alias added (the human reported a total above the size of the disk).
- 2027-01-01T10:19:10Z: 0000017-root-alias set to active (first planned row).
- 2027-01-01T10:27:50Z: 0000017-root-alias set to shipped (PR 17 squashed into main).
- 2027-01-01T11:46:22Z: 0000018-scan-memory added (the human approved the memory change).
- 2027-01-01T11:46:24Z: 0000018-scan-memory set to active (first planned row).
- 2027-01-01T12:09:07Z: 0000018-scan-memory set to shipped (PR 19 squashed into main).
- 2027-01-01T14:15:21Z: 0000019-system-volumes added (the human asked what Unknown holds and approved the change).
- 2027-01-01T14:15:22Z: 0000019-system-volumes set to active (first planned row).
- 2027-01-01T14:25:14Z: 0000019-system-volumes set to shipped (PR 21 squashed into main).
- 2027-01-01T21:36:12Z: 0000020 to 0000027 added (the human approved eight improvements).
- 2027-01-01T21:36:14Z: 0000020-disk-first set to active (first planned row).
- 2027-01-01T21:42:02Z: 0000020-disk-first set to shipped (PR 23 squashed into main).
- 2027-01-01T21:42:03Z: 0000021-skipped-folders set to active (first planned row).
- 2027-01-01T21:47:44Z: 0000021-skipped-folders set to shipped (PR 24 squashed into main).
- 2027-01-01T21:47:45Z: 0000022-reuse-scan set to active (first planned row).
- 2027-01-01T21:52:24Z: 0000022-reuse-scan set to shipped (PR 25 squashed into main).
- 2027-01-01T21:52:25Z: 0000023-scan-progress set to active (first planned row).
- 2027-01-01T22:02:32Z: 0000023-scan-progress set to shipped (PR 26 squashed into main).
- 2027-01-01T22:02:33Z: 0000024-trash-size set to active (first planned row).
- 2027-01-01T22:13:12Z: 0000024-trash-size set to shipped (PR 27 squashed into main).
- 2027-01-01T22:13:13Z: 0000025-external-disks set to active (first planned row).
- 2027-01-01T22:24:51Z: 0000025-external-disks set to shipped (PR 28 squashed into main).
- 2027-01-01T22:24:53Z: 0000026-file-filter set to active (first planned row).
- 2027-01-01T22:36:06Z: 0000026-file-filter set to shipped (PR 29 squashed into main).
- 2027-01-01T22:36:07Z: 0000027-saved-scans set to active (first planned row).
- 2027-01-01T22:58:28Z: 0000027-saved-scans set to shipped (PR 30 squashed into main).
- 2027-01-01T22:58:30Z: 0000028-progress-finish added (a rendered picture showed the flaw in 0000023).
- 2027-01-01T22:58:31Z: 0000028-progress-finish set to active (first planned row).
- 2027-01-01T23:03:34Z: 0000028-progress-finish set to shipped (PR 31 squashed into main).
- 2027-01-02T07:07:19Z: 0000029 to 0000038 added (the human asked for a feature set as strong as TreeSize).
- 2027-01-02T07:07:25Z: 0000029-treemap set to active (first planned row).
- 2027-01-02T07:16:05Z: 0000029-treemap set to shipped (PR 33 squashed into main).
- 2027-01-02T07:16:07Z: 0000030-statistics set to active (first planned row).
- 2027-01-02T07:26:39Z: 0000030-statistics set to shipped (PR 34 squashed into main).
- 2027-01-02T07:26:40Z: 0000031-scan-search set to active (first planned row).
- 2027-01-02T07:34:19Z: 0000031-scan-search set to shipped (PR 35 squashed into main).
- 2027-01-02T07:34:20Z: 0000032-duplicates set to active (first planned row).
- 2027-01-02T07:41:52Z: 0000032-duplicates set to shipped (PR 36 squashed into main).
- 2027-01-02T07:41:53Z: 0000033-details-tree set to active (first planned row).
- 2027-01-02T07:49:31Z: 0000033-details-tree set to shipped (PR 37 squashed into main).
- 2027-01-02T07:49:33Z: 0000034-exports set to active (first planned row).
- 2027-01-02T07:59:32Z: 0000034-exports set to shipped (PR 38 squashed into main).
- 2027-01-02T07:59:33Z: 0000035-scan-history set to active (first planned row).
- 2027-01-02T08:09:48Z: 0000035-scan-history set to shipped (PR 39 squashed into main).
- 2027-01-02T08:09:49Z: 0000036-exclusions set to active (first planned row).
- 2027-01-02T08:25:54Z: 0000036-exclusions set to shipped (PR 40 squashed into main).
- 2027-01-02T08:25:55Z: 0000037-command-line set to active (first planned row).
- 2027-01-02T08:36:40Z: 0000037-command-line set to shipped (PR 41 squashed into main).
- 2027-01-02T08:36:41Z: 0000038-space-alert set to active (first planned row).
- 2027-01-02T08:50:56Z: 0000038-space-alert set to shipped (PR 42 squashed into main).
- 2027-01-02T08:50:58Z: 0000039 added (two reviews of 0000029 to 0000038 found 20 faults).
- 2027-01-02T08:50:59Z: 0000039-review-fixes set to active (first planned row).
- 2027-01-02T09:10:17Z: 0000039-review-fixes set to shipped (PR 43 squashed into main).
