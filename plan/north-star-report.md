---
title: "North Star Report"
summary: "What the agent built towards the north star, and what remains open."
---
# North Star Report

**Achieved:** 2027-01-01T23:03:37Z
**North star:** `plan/north-star.md`

## Summary

Spacious Disk builds, scans a folder or disk, and ranks the largest folders and files. All 26 roadmap features are on `main`. The human reported three faults after the first report, and features 13 to 15 fix them. Feature 16 lowers the memory use of a scan, and feature 17 names the space of the macOS volumes. The human approved eight improvements on January 1, 2027, and features 18 to 25 add them. Feature 26 fixes a flaw in feature 21. In a clean clone, 127 of 127 tests pass and `make-app.sh` builds the app. The human still has 28 checks to do, including the launch from Finder.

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
- In **Settings**, turn off **Remember the last scan**. The saved scans move to the Trash.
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
- Dark mode: the offscreen pictures draw text on glass in black, so they prove nothing about it.

### Work for the human

- Sign the app with a Developer ID and notarise it. Both need the human's Apple account.
- GitHub may still serve the two replaced commits by their hash. Only GitHub Support can remove them.
