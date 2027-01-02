---
title: "North Star Report"
summary: "What the agent built towards the north star, and what remains open."
---
# North Star Report

**Achieved:** 2027-01-02T09:10:18Z
**North star:** `plan/north-star.md`

## Summary

Spacious Disk builds, scans a folder or disk, and ranks the largest folders and files. All 37 roadmap features are on `main`, at version 0.37.0. In a clean clone, 198 of 198 tests pass and `make-app.sh` builds the app.

- Features 13 to 15 fix three faults that the human reported.
- Features 16 and 17 lower the memory use and name the space of the macOS volumes.
- Features 18 to 26 add the eight improvements that the human approved, and one fix.
- Features 27 to 36 add the parts of TreeSize that the app lacked. The human asked for them on January 2, 2027.
- Feature 37 fixes the faults that two reviews found in those ten features.

The human still has 40 checks to do. Nobody has used the new views in the app itself.

## Shipped features

| Order | Feature id | Title | PR | Version |
|-------|-----------|-------|----|---------|
| 1 | 0000001-build-and-run | Build and run the app | [#1](https://github.com/Spacious-Disk/spacious-disk/pull/1) | 0.1.0 |
| 2 | 0000002-component-docs | Add the component manifest and docs | [#2](https://github.com/Spacious-Disk/spacious-disk/pull/2) | 0.2.0 |
| 3 | 0000003-scanner-unit-tests | Test the scanner and removal | [#3](https://github.com/Spacious-Disk/spacious-disk/pull/3) | 0.3.0 |
| 4 | 0000004-verification-checklist | Pass the verification checklist | [#4](https://github.com/Spacious-Disk/spacious-disk/pull/4) | 0.4.0 |
| 5 | 0000005-app-project-and-icon | Build the app from an Xcode project, with an icon | [#5](https://github.com/Spacious-Disk/spacious-disk/pull/5) | 0.5.0 |
| 6 | 0000006-skipped-folder-count | Count the folders that a scan can't read | [#6](https://github.com/Spacious-Disk/spacious-disk/pull/6) | 0.6.0 |
| 7 | 0000007-chart-hover-selection | Link chart segments and rows on hover | [#7](https://github.com/Spacious-Disk/spacious-disk/pull/7) | 0.7.0 |
| 8 | 0000008-quick-look | Preview the selected item with Quick Look | [#8](https://github.com/Spacious-Disk/spacious-disk/pull/8) | 0.8.0 |
| 9 | 0000009-hard-link-dedup | Count each hard-linked file once | [#9](https://github.com/Spacious-Disk/spacious-disk/pull/9) | 0.9.0 |
| 10 | 0000010-smart-suggestions | Suggest large items that people often remove | [#10](https://github.com/Spacious-Disk/spacious-disk/pull/10) | 0.10.0 |
| 11 | 0000011-menu-commands | Add File and View menu commands | [#11](https://github.com/Spacious-Disk/spacious-disk/pull/11) | 0.11.0 |
| 12 | 0000012-reduce-motion | Stop all motion while Reduce Motion is on | [#12](https://github.com/Spacious-Disk/spacious-disk/pull/12) | 0.12.0 |
| 13 | 0000015-results-scrollbars | Keep the results inside the window | [#14](https://github.com/Spacious-Disk/spacious-disk/pull/14) | 0.13.0 |
| 14 | 0000016-disk-total | Account for all the used space on a disk | [#15](https://github.com/Spacious-Disk/spacious-disk/pull/15) | 0.14.0 |
| 15 | 0000017-root-alias | Count the startup disk once | [#17](https://github.com/Spacious-Disk/spacious-disk/pull/17) | 0.15.0 |
| 16 | 0000018-scan-memory | Lower the memory use of large scans | [#19](https://github.com/Spacious-Disk/spacious-disk/pull/19) | 0.16.0 |
| 17 | 0000019-system-volumes | Show the macOS system volumes in a disk scan | [#21](https://github.com/Spacious-Disk/spacious-disk/pull/21) | 0.17.0 |
| 18 | 0000020-disk-first | Open on the startup disk | [#23](https://github.com/Spacious-Disk/spacious-disk/pull/23) | 0.18.0 |
| 19 | 0000021-skipped-folders | List the skipped folders | [#24](https://github.com/Spacious-Disk/spacious-disk/pull/24) | 0.19.0 |
| 20 | 0000022-reuse-scan | Reuse a disk scan for its folders | [#25](https://github.com/Spacious-Disk/spacious-disk/pull/25) | 0.20.0 |
| 21 | 0000023-scan-progress | Show how far a scan is | [#26](https://github.com/Spacious-Disk/spacious-disk/pull/26) | 0.21.0 |
| 22 | 0000024-trash-size | Show what the Trash holds | [#27](https://github.com/Spacious-Disk/spacious-disk/pull/27) | 0.22.0 |
| 23 | 0000025-external-disks | List external disks | [#28](https://github.com/Spacious-Disk/spacious-disk/pull/28) | 0.23.0 |
| 24 | 0000026-file-filter | Filter the largest files | [#29](https://github.com/Spacious-Disk/spacious-disk/pull/29) | 0.24.0 |
| 25 | 0000027-saved-scans | Remember the last scan | [#30](https://github.com/Spacious-Disk/spacious-disk/pull/30) | 0.25.0 |
| 26 | 0000028-progress-finish | Finish the progress ring | [#31](https://github.com/Spacious-Disk/spacious-disk/pull/31) | 0.26.0 |
| 27 | 0000029-treemap | Show folders as a treemap | [#33](https://github.com/Spacious-Disk/spacious-disk/pull/33) | 0.27.0 |
| 28 | 0000030-statistics | Break a scan down by type and age | [#34](https://github.com/Spacious-Disk/spacious-disk/pull/34) | 0.28.0 |
| 29 | 0000031-scan-search | Search the whole scan | [#35](https://github.com/Spacious-Disk/spacious-disk/pull/35) | 0.29.0 |
| 30 | 0000032-duplicates | Find duplicate files | [#36](https://github.com/Spacious-Disk/spacious-disk/pull/36) | 0.30.0 |
| 31 | 0000033-details-tree | Show a details tree | [#37](https://github.com/Spacious-Disk/spacious-disk/pull/37) | 0.31.0 |
| 32 | 0000034-exports | Export a report | [#38](https://github.com/Spacious-Disk/spacious-disk/pull/38) | 0.32.0 |
| 33 | 0000035-scan-history | Compare with an older scan | [#39](https://github.com/Spacious-Disk/spacious-disk/pull/39) | 0.33.0 |
| 34 | 0000036-exclusions | Leave folders out of a scan | [#40](https://github.com/Spacious-Disk/spacious-disk/pull/40) | 0.34.0 |
| 35 | 0000037-command-line | Scan from the command line | [#41](https://github.com/Spacious-Disk/spacious-disk/pull/41) | 0.35.0 |
| 36 | 0000038-space-alert | Warn about low space | [#42](https://github.com/Spacious-Disk/spacious-disk/pull/42) | 0.36.0 |
| 37 | 0000039-review-fixes | Fix what a review found | [#43](https://github.com/Spacious-Disk/spacious-disk/pull/43) | 0.37.0 |

## Decisions

| ADR | Title | Decided by |
|-----|-------|-----------|
| ADR-0001 | Split the north star into twelve features | agent |
| ADR-0002 | Name the app Spacious Disk and release it under MIT | human |
| ADR-0003 | Set the bundle ID and keep the target name | agent |
| ADR-0004 | Describe the app as one component that sets the version | agent |
| ADR-0005 | Test with Swift Testing and a macOS CI job | agent |
| ADR-0006 | Lower the aggregate entry when a removal hits a hidden item | agent |
| ADR-0007 | Let a test replace the move to the Trash | agent |
| ADR-0008 | Build the bundle from an Xcode project and keep the package | agent |
| ADR-0009 | Count unreadable folders and show one notice | agent |
| ADR-0010 | Find the chart segment under the pointer with angle maths | agent |
| ADR-0011 | Preview files with the SwiftUI Quick Look modifier | agent |
| ADR-0012 | Count each hard-linked file once per scan | agent |
| ADR-0013 | Suggest items from five known places | agent |
| ADR-0014 | Drive the front window from the menu bar | agent |
| ADR-0015 | Stop all motion with one rule per window | agent |
| ADR-0016 | Stop the detail view from setting the window height | agent |
| ADR-0017 | Start a disk scan from the used space | agent |
| ADR-0018 | Skip the second name of the startup disk | agent |
| ADR-0019 | Share one folder URL between the files in it | agent |
| ADR-0020 | Show the macOS system volumes as one item | agent |
| ADR-0021 | Open on the startup disk | agent |
| ADR-0022 | Name the skipped folders in two groups | agent |
| ADR-0023 | Share one tree between locations | agent |
| ADR-0024 | Estimate the progress from the used space | agent |
| ADR-0025 | Show the Trash but never empty it | agent |
| ADR-0026 | List local disks that the user can change | agent |
| ADR-0027 | Filter only the files that the scan kept | agent |
| ADR-0028 | Save the last scan of each location | agent |
| ADR-0029 | Show a full ring when the scan ends | agent |
| ADR-0030 | Draw the treemap in one canvas | agent |
| ADR-0031 | Count types and ages during the scan | agent |
| ADR-0032 | Search the tree in memory | agent |
| ADR-0033 | Find duplicates by content and protect one copy | agent |
| ADR-0034 | Add the tree as a third style of the Folders view | agent |
| ADR-0035 | Write reports without a library | agent |
| ADR-0036 | Keep up to 10 scans of each location | agent |
| ADR-0037 | Leave out items by path or by name | agent |
| ADR-0038 | Let the app run as a command | agent |
| ADR-0039 | Warn about a low disk while the app runs | agent |
| ADR-0040 | Clear the selection when a row closes | agent |

## Stops

| Feature id | Stop | Resolution |
|-----------|------|-----------|
| 0000001-build-and-run | The push failed, because the repository had no `origin` remote. | The human approved the GitHub repository. |
| 0000002-component-docs | The squash commit of PR 1 had a personal author address. | The human approved a rewrite of `main`. Commit `d7de4e0` replaced it. |
| 0000003-scanner-unit-tests | The squash commit of PR 2 had a personal author address. | The human approved a second rewrite. Commit `8b66177` replaced it. |

## Open items

The backlog is empty, and the agent dropped no roadmap row.

### Checks for the human

The agent marked none of these as passed. `HANDOFF.md` section 8 holds the same list.

- Look at the app icon in Finder and the Dock.
- Double-click the app in Finder. The Dock icon and the menu bar appear, and the window takes the focus.
- In **Settings**, choose each appearance. Every window changes at once, and **Automatic** follows the system.
- Quit and open the app again. The appearance stays.
- Scan Home. The progress moves, and **Stop** works.
- Open a folder and go back. The animation and the breadcrumbs match the direction.
- Point at a chart segment, a legend entry, and a row. Each one highlights the matching item. One click on a segment selects its row, and a double-click opens the folder.
- Select a file and press the spacebar. Quick Look opens, follows the selection, and closes on the next press.
- Scan Home and open **Suggestions**. The groups, notes, and sizes look right, and the app has selected nothing.
- Choose **Show in Finder**. Finder selects the file.
- Move a test file to the Trash. The app asks first, the file reaches the Trash, and the chart and the list update.
- Select an item and press `⌘⌫`. The app asks to move it to the Trash.
- Open the File and View menus before, during, and after a scan. The right commands are on, and each shortcut works.
- Without Full Disk Access, scan Home. A notice shows how many folders the scan skipped. Its button opens the Full Disk Access settings.
- Scan Macintosh HD. The total matches Used in the sidebar, and "No permission or unidentified" shrinks after the app gets Full Disk Access.
- Watch Activity Monitor during that scan. The memory use stays reasonable.
- Turn on Reduce Motion in System Settings while the app runs. Nothing slides, grows, or spins, and a scan still shows its progress.
- Scan Home without Full Disk Access. The sidebar, the chart, and the list with its scrollbar all stay in the window, also at the smallest size.
- Open a new window. The startup disk comes first in the sidebar, has its Finder name, and waits for a click on **Scan**.
- Scan the startup disk and choose **Show Folders** in the notice. The list shows both groups, and **Show in Finder** works from a right-click.
- Scan the startup disk, and then choose **Home**. The results appear at once, and the subtitle names the disk scan. A move to the Trash changes both.
- Scan the startup disk. The ring fills up, and the percentage grows from 0. A first scan of a folder shows a spinning ring instead.
- Move a test file to the Trash. A notice shows the size of the Trash, and **Open Trash** opens it in Finder. Empty the Trash and return to the app, and the notice goes away.
- Connect an external disk. It appears in the sidebar, the gauge follows it, and a scan works. Eject it during a scan, and the app goes back to the startup disk.
- Open **Largest Files** and set each part of the filter. The count and the table follow, and a hidden file leaves the selection. While you type, `⌘⌫` clears the text.
- Scan the startup disk, quit, and open the app again. The results come back with their date. A second scan shows arrows beside the items that changed.
- In **Settings**, turn off **Remember earlier scans**. The saved scans move to the Trash.
- Press `⌘T` in the **Folders** view. The treemap fills the window and follows a resize. Point, click, double-click, and right-click an area, and each one acts on the right item.
- Scan the startup disk and press `⌘4`. The **Statistics** view looks right. A click on a kind and a double-click on an extension list the matching files.
- Press `⌘F` after a scan and type a name. Results follow the typing, each menu narrows them, and a double-click opens the folder of a result.
- Open **Duplicates** and search Downloads. The groups look right. One copy in each group stays out of reach, and a move to the Trash takes only the selected copies.
- Press `⌥⌘T` in the **Folders** view. Folders expand in place, each column sorts every level, and the menu acts on items at any level.
- Press `⌘E` after a scan and save a report in each format. The CSV opens in Numbers, the HTML opens in Safari, and the PDF opens in Preview.
- Scan a folder twice, with a large new file between the scans. **Changes** lists the file, and the list still shows it after a restart of the app.
- Right-click a folder and choose **Leave Out of Scans**, then rescan. The folder stays out, a notice says so, and **Settings** lists the rule.
- Follow the README to scan from Terminal and on a schedule. The report appears, and the **Changes** view shows a scan that used `--remember`.
- In **Settings**, set the limit above the space left on a disk. The notice shows, **Hide** removes it, and the notification arrives once after you allow it.
- In the details, open a folder, select an item in it, and close the folder. **Move to Trash** in the File menu then turns grey.
- Turn on the notification in Settings for the first time and answer the question of macOS. If a disk is low, one notification follows.
- Look at both themes on macOS 26 or later, and on macOS 15 if one is available. Both look right.

### Gaps in the evidence

- 0000010-smart-suggestions, REQ-002 AC-3: nobody has looked at the Suggestions view. The permission check refused the script that draws it with a made-up home folder.
- 0000010-smart-suggestions: nobody has measured how long the search for suggestions takes.
- 0000011-menu-commands: nobody has pressed `⌘⌫`, `⌘O`, or `⌘R` in the app itself. The Mac had a locked screen, so the checks used a test window with a simulated focus.
- 0000012-reduce-motion: nobody has changed the system setting while the app runs.
- 0000015-results-scrollbars: nobody has repeated the Home scan that showed the fault. The agent repeated it in a test window.
- 0000017-root-alias: the agent scanned Macintosh HD in a test window, and the total matched Used. Nobody has repeated that scan in the app itself.
- 0000018-scan-memory: a command-line program measured the scanner. Macintosh HD peaked at 734 MB, and the old code at 4,596 MB. Nobody has measured the app itself.
- 0000019-system-volumes: nobody has looked at the two special items in the app. The sizes of the volumes match `diskutil` on one Mac.
- 0000020 to 0000028: nobody has used the new parts in the app. The agent saw offscreen pictures of the results, the filter, the setting, the list of skipped folders, and the progress ring.
- 0000025-external-disks: a mounted test image stood in for a disk. Nobody has connected or ejected a real one.
- 0000027-saved-scans: a command-line program saved and loaded a scan of the startup disk. The file took 4 MB, and the load took 0.2 s. Nobody has restarted the app itself.
- 0000029 to 0000039: nobody has used the new parts in the app. The agent tested them with temporary folders and looked at offscreen pictures.
- 0000034-exports: nobody has opened a CSV report in Excel or Numbers.
- 0000037-command-line: the agent ran the command, but nobody has installed the weekly schedule from the README.
- 0000038-space-alert: nobody has seen a real notification.
- 0000032-duplicates: the description of PR #36 says "No critical, high, or medium finding". The security report lists one medium finding with its mitigation. The archive holds the correct text.
- 0000039-review-fixes: no test covers the redraw of the treemap, the focus of the search field, or the answer to the permission question.
- Dark mode: the offscreen pictures draw text on glass in black, so they prove nothing about it.

### Differences from TreeSize

These parts of TreeSize for Windows are not in the app:

- Move, copy, or compress many files at once
- Native Excel files and reports by email
- Owners and permissions in the lists
- Scans of cloud storage and servers, apart from a network disk that the Mac has mounted
- Saved searches

### Work for the human

- Sign the app with a Developer ID and notarise it. Both need the human's Apple account.
- GitHub may still serve the two replaced commits by their hash. Only GitHub Support can remove them.
