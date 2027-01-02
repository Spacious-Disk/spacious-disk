# Spacious Disk: Handoff Notes for Claude Code

**Date:** 2026-11-13
**Status:** The app builds and launches with Xcode 27.3. Section 8 lists the checks to run.

---

## 1. Summary

Spacious Disk is a native macOS disk-usage analyser written in SwiftUI. It scans a folder or disk and ranks the largest folders and files, biggest first, so the user can see where space could be freed.

### Original brief

- A macOS desktop app (latest version) that analyses disk usage
- Lists the biggest files and folders, biggest first, to show how space could be freed
- Beautiful, with animations that feel native to macOS and a subtle but appealing colour scheme
- Light and dark themes chosen in Settings, with **follow system** as the default

### Technology decisions

| Decision | Choice | Reason |
|---|---|---|
| UI framework | SwiftUI + Swift Charts | Native look, built-in animations, Liquid Glass |
| Target OS | macOS 26 Tahoe, minimum macOS 15 | Liquid Glass on 26, material fallback on 15 |
| Project format | Xcode project for the app, Swift Package for `swift run` and `swift test` | The project gives the bundle its icon and entitlements. See ADR-0008. |
| Language mode | Swift 6 tools, **Swift 5 language mode** | Avoids strict-concurrency errors on the first build |
| Sandbox | None | Needs to read arbitrary folders; not App Store ready |
| Size measure | Allocated size (`totalFileAllocatedSize`) | Matches the space actually used on disk (sparse and compressed files) |

---

## 2. Steps to a working build

```mermaid
flowchart TD
    A[Clone Spacious-Disk/spacious-disk] --> B[cd spacious-disk]
    B --> C[swift build]
    C -->|errors| D[Fix compile errors<br/>see section 6]
    D --> C
    C -->|success| E[swift run<br/>smoke test]
    E --> F[Grant Full Disk Access<br/>to Terminal / Xcode]
    F --> G[Work through the<br/>section 8 checklist]
    G --> H[./scripts/make-app.sh]
    H --> I[build/Spacious Disk.app]
```

### Requirements

- macOS 26 Tahoe (macOS 15 Sequoia also works)
- **Xcode 26 or later.** The macOS 26 SDK is needed for `glassEffect` and `.glassProminent`, even with the `#available` checks.

### Commands

```bash
cd spacious-disk

# Debug build and run
swift build
swift run

# Release run
swift run -c release

# Build a double-clickable, ad-hoc signed app bundle
./scripts/make-app.sh          # creates "build/Spacious Disk.app"
```

Or in Xcode: open `SpaciousDisk.xcodeproj`, choose the **Spacious Disk** scheme and **My Mac**, then press ⌘R.

### Permissions

To scan protected folders (Mail, Safari, other users' data and so on), grant **Full Disk Access** in System Settings › Privacy & Security › Full Disk Access to:

- Terminal or Xcode while developing
- `Spacious Disk.app` once bundled

---

## 3. Features

### Main window

- **Sidebar:** the startup disk, Home, Downloads, Documents, Desktop, Applications, plus any folder chosen with ⌘O (listed under *Folders*). A new window selects the startup disk. Connected local disks that the user can change sit below the startup disk
- **Disk gauge:** bar with Used and Available at the foot of the sidebar, refreshed every 30 seconds. It shows the selected disk, or the startup disk for a folder
- **Welcome screen:** shown for each location until it is scanned. It has a large "Scan" button and, for the startup disk, a Full Disk Access hint with a button that opens System Settings.
- **Scanning screen:** live byte and file counts, current path, Stop button. The ring fills up with an approximate percentage for a disk or a rescan, and ends full. It spins for a first folder scan
- **Results are kept per location**, so switching sidebar items doesn't lose a scan. A location inside a newer finished scan shows its part of that scan, and the subtitle names the source. The last scan of each location comes back after a restart, with its date
- **Changes view:** a chart of the size over time. A table lists each change of 10 MB or more since the scan that the user picks

### Results

- **Folders view:**
  - Breadcrumb bar with the folder's total size and item count, or Used and Available for a disk
  - Ring chart of the top eight children, "macOS system volumes" and "No permission or unidentified" for a disk, and "Everything else"
  - Point at a segment to highlight its row, click to select it, or double-click to open it
  - Ranked list with icon, name, percentage, size and a proportional bar. An arrow shows a change of 10 MB or more since the scan before
  - Double-click a folder to drill in; ⌘↑ or the breadcrumbs to go back
- **Treemap:** another style of the Folders view. Nested areas show up to four levels, and a caption names the item under the pointer. Click to select, double-click to open
- **Details:** a third style of the Folders view. An expandable table with size, shares, items, and last change. A click on a column sorts every level
- **Largest Files view:** a table of the biggest files and bundles anywhere in the scan (name, size bar, modified date, location), with a summary of the top 10 and the current selection
  - A filter bar narrows the table by name or folder, kind, and age. It covers only the files that the scan kept
- **Statistics view:** kinds and age groups as bars, and a table of extensions. It counts every file, as of the scan. A kind or an extension leads to its largest files
- **Search view:** finds items by name, wildcard, or regular expression, and by size, kind, and age. It covers the tree in memory. Double-click a result to open its folder
- **Duplicates view:** groups of files with the same content, with the space that each group frees. **Select Copies** keeps the newest or the oldest copy. A clone shows that it shares its space

### Actions

| Action | How |
|---|---|
| Scan / Rescan | Toolbar button, File menu, or ⌘R |
| Stop scan | Toolbar button, File menu, or ⌘. |
| Scan a chosen folder | Sidebar button, File menu, or ⌘O |
| Switch the view | Picker, View menu, or ⌘1 to ⌘7 |
| Export a report | Toolbar button, File menu, or ⌘E |
| Scan without a window | `Spacious scan <folder>` in Terminal, or a launchd schedule |
| Search the scan | View menu, or ⌘F |
| Switch between list and treemap | Picker, View menu, or ⌘T |
| Show the details | Picker, View menu, or ⌥⌘T |
| Open folder | Double-click, or Open in the context menu |
| Enclosing folder | ⌘↑ or breadcrumbs |
| Show in Finder | Context menu, or double-click a file |
| Move to Trash | Context menu, File menu, or ⌘⌫, with optional confirmation; sizes update in place |

### Settings (⌘,)

| Tab | Setting | Default |
|---|---|---|
| General | Appearance: Automatic / Light / Dark (picked from mini window previews) | Automatic |
| General | Ask before moving items to the Trash | On |
| General | Warn when a disk has less than | 10 GB |
| General | Also send a notification | Off |
| General | Remember earlier scans | On |
| Exclusions | Folders and names that a scan leaves out | None |
| Scanning | Include hidden files and folders | On (`~/Library` is often the biggest) |
| Scanning | Treat apps and bundles as single items | On |
| Scanning | Items listed per folder (100 / 250 / 500 / 1,000) | 250 |
| Scanning | Largest files to keep (100 / 200 / 500 / 1,000) | 200 |

The appearance setting goes through `NSApp.appearance`, so every window (main, Settings, alerts, menus) switches together. Automatic sets it to `nil`, which follows the system setting.

---

## 4. Design system

### Palette (`Theme/Palette.swift`)

Muted, desaturated hues. Each colour has a lighter dark-mode version so contrast stays even. An item's colour comes from a hash of its name, so it keeps the same colour while drilling in and out.

| Name | Light | Dark |
|---|---|---|
| Slate blue | `#5B7DB1` | `#86A5DA` |
| Sage | `#6F9E87` | `#8FC2A8` |
| Dusty rose | `#C27C8E` | `#E09CAE` |
| Sand | `#C9A15B` | `#E2BF7E` |
| Lavender | `#8C7BB8` | `#AE9FDB` |
| Teal | `#4E9AA6` | `#72BCC7` |
| Terracotta | `#C47B5A` | `#E09A7C` |
| Olive | `#8E9B5A` | `#B0BC7C` |
| Other / aggregate | `#A9ADB5` | `#6B7079` |
| No permission or unidentified | `#7C818B` | `#9AA0AB` |
| macOS system volumes | `#566273` | `#B9C3D3` |
| Accent (tint) | `#4F8A8B` | `#7DBFC0` |
| Backdrop gradient | `#F6F7F9` → `#ECEFF3` | `#1C1E22` → `#16181B` |

### Surfaces

- `glassCard()`: `.glassEffect(.regular, in: .rect(cornerRadius:))` on macOS 26; `.regularMaterial` plus a hairline border on macOS 15
- The detail view accepts any height, so its content can't stretch the window. In a short window, the chart card scrolls.
- `prominentButton()`: `.glassProminent` on macOS 26; `.borderedProminent` on macOS 15

### Animations

| Element | Animation |
|---|---|
| Ring chart | Spring sweep-in on appear; the segment under the pointer, or else the selected one, grows and the others dim |
| List bars | Spring growth from the left, staggered 25 ms per row for the first 20 rows |
| Numbers | `.contentTransition(.numericText())` for sizes and counts |
| Drill in / out | `.push` transition from the trailing or leading edge depending on direction |
| Phase changes | Opacity and scale between Welcome, Scanning and Results |
| Folders / Largest Files switch | Asymmetric move and opacity |
| Welcome icon | `.symbolEffect(.breathe)` |
| Scanning ring | Fills up if the app knows the total. Otherwise, a linear rotation repeats forever |
| Appearance picker | `matchedGeometryEffect` selection ring with a spring |
| Disk gauge | Spring fill on appear |

With Reduce Motion on, `followsReduceMotion()` stops all of these at the top of each window. A scanning ring without a total then shows a full circle.

---

## 5. Architecture

```mermaid
flowchart LR
    subgraph UI [SwiftUI views - MainActor]
        CV[ContentView] --> SB[SidebarView]
        CV --> DV[DetailView]
        DV --> WV[WelcomeView]
        DV --> SV[ScanningView]
        DV --> RV[ResultsView]
        RV --> FB[FolderBrowser]
        RV --> LF[LargestFilesView]
        FB --> UC[UsageChart]
        FB --> IR[ItemRow]
    end
    CV --> SS[SessionStore]
    SS --> SM[ScanModel<br/>one per Location]
    SM -->|Task.detached| DS[DiskScanner]
    DS --> SP[ScanProgress<br/>locked counters]
    SM -->|polls every 120 ms| SP
    DS -->|returns| FN[FileNode tree<br/>+ LargeFile list]
    SM --> FN
```

### Data flow

1. `ContentView` keeps the sidebar `selection`. `SessionStore` returns (or creates) a `ScanModel` for that `Location`. If a newer scan covers the location, the model shares its nodes (ADR-0023).
2. `ScanModel.start()` reads `ScanOptions.current` from `UserDefaults` and runs `DiskScanner.scan(root:)` in a `Task.detached`. Cancellation is passed on with `withTaskCancellationHandler`.
3. `DiskScanner`:
   - Depths 0–1 run in parallel through a `TaskGroup`; deeper levels are synchronous and recursive
   - Skips symbolic links and **any mount point** (`isVolume`), so a scan of `/` doesn't re-enter `/System/Volumes/*`, `/Volumes/*` or `/dev`. It also skips `/.nofollow`, the second name of the startup disk
   - Bundles are measured in full but kept as one leaf node when *treat as single items* is on
   - Each folder keeps only its largest `childLimit` children; the rest are merged into one `"N smaller items"` aggregate node. The merge runs during the scan, and the files in one folder share its URL, which keeps memory use low on whole-disk scans (ADR-0019)
   - The largest-files list is merged and trimmed to `largestFilesLimit` at each level
4. While the scan runs, a polling task reads `ScanProgress.snapshot` every 120 ms and animates the counters. The percentage compares the found space with Used, or with the scan before (ADR-0024).
5. Trash: `FileManager.trashItem`, then `FileNode.applyRemoval(ofPath:bytes:)` walks down from the root, subtracting the size from each ancestor and removing the node. The largest-files list is filtered by path prefix. If the scan covers `~/.Trash`, that folder grows by the same size. When the app becomes active, `refreshTrash()` measures it again (ADR-0025). If the removed item holds the open folder, the Folders view returns to the top. In the details, a closed folder clears the selection of its items (ADR-0040).

### File map

| File | Responsibility |
|---|---|
| `Package.swift` | Executable target, macOS 15 minimum, Swift 5 language mode |
| `Model/CommandLine.swift` | `CommandLineTool`, which scans without a window (ADR-0038) |
| `SpaciousApp.swift` | `@main`, which picks the command line or the app, WindowGroup and Settings scenes, `AppDelegate` (makes the app a normal foreground app when run from SwiftPM), applies the appearance |
| `Model/FileNode.swift` | `@Observable` tree node (weak `parent`, sorted `children`, `lineage`, `applyRemoval`); `LargeFile` struct |
| `Model/Disks.swift` | `Disks`, which finds the disks for the sidebar (ADR-0026) |
| `Model/DiskScanner.swift` | `ScanProgress` (NSLock) and `DiskScanner` |
| `Model/Duplicates.swift` | `Duplicates`, the finder, and `DuplicateSearch`, its state and selection (ADR-0033) |
| `Model/Exclusions.swift` | `Exclusions`, the rules for what a scan leaves out (ADR-0037) |
| `Model/FileFilter.swift` | `FileFilter`, which narrows the largest files by name, kind, and age (ADR-0027) |
| `Model/Report.swift` | `Report`, which holds the results of one folder and writes CSV and HTML (ADR-0035) |
| `Model/SavedScan.swift` | `SavedScan` and `ScanStore`, which keep the last scan of each location (ADR-0028) |
| `Model/ScanHistory.swift` | The history in `ScanStore`, and `ScanChange`, which compares two trees (ADR-0036) |
| `Model/SpaceAlert.swift` | `SpaceAlert`, which finds the disks with little space left (ADR-0039) |
| `Model/ScanSearch.swift` | `ScanSearch`, which finds items in the tree (ADR-0032) |
| `Model/ScanStatistics.swift` | `ScanStatistics`, `Tally`, and `AgeGroup` (ADR-0031) |
| `Model/Treemap.swift` | `Treemap`, which lays out the nested areas (ADR-0030) |
| `Model/ScanModel.swift` | `Location` enum, `ResultsMode`, `ScanModel` (phase, progress, navigation, Trash), `SessionStore`, `VolumeInfo` |
| `Settings/AppSettings.swift` | `SettingsKey`, `Appearance` (with `apply()`), `ScanOptions` |
| `Settings/SettingsView.swift` | General and Scanning tabs, `AppearanceTile`, `MiniWindow` |
| `Theme/Palette.swift` | Adaptive colours, `Backdrop`, `glassCard()`, `prominentButton()`, `Int64.bytes` |
| `Views/ContentView.swift` | Split view, toolbar, folder picker, `DetailView` phase switch |
| `Views/SidebarView.swift` | Locations list, Scan Folder button, `VolumeGauge` |
| `Views/WelcomeView.swift` | Welcome screen |
| `Views/AccessNotice.swift` | `FullDiskAccessNotice`, `SkippedFoldersNotice`, the list of skipped folders, and `TrashNotice` |
| `Views/ScanningView.swift` | Progress ring and live counters |
| `Views/ResultsView.swift` | Mode picker, Trash confirmation and error alert, `FolderBrowser`, `Breadcrumbs` |
| `Views/SearchView.swift` | The search fields and the table of results |
| `Views/DuplicatesView.swift` | The options, the progress, and the groups |
| `Views/ExportSheet.swift` | The format, the levels, and the smallest item of a report |
| `Views/ReportPages.swift` | The pages of a PDF report |
| `Views/ChangesView.swift` | The chart of the history and the table of changes |
| `Settings/ExclusionSettings.swift` | The list of rules, the notice, and the menu command |
| `Views/SpaceNotice.swift` | The notice, the check every 5 minutes, and its settings |
| `Views/StatisticsView.swift` | Kinds, age groups, and the table of extensions |
| `Views/DetailsView.swift` | The expandable table and its rows (ADR-0034) |
| `Views/TreemapView.swift` | The treemap in one `Canvas`, with its caption and menu |
| `Views/UsageChart.swift` | Swift Charts `SectorMark` ring, centre label, legend |
| `Theme/Motion.swift` | The Reduce Motion rule for each window |
| `Views/MenuCommands.swift` | File and View menus, with every shortcut |
| `Views/QuickLook.swift` | The spacebar and the Quick Look panel for both result views |
| `Views/ChartSlices.swift` | The segments of the ring, and the segment under the pointer |
| `Views/ItemRow.swift` | Ranked row with animated bar; `FileIcon` with an `NSCache` |
| `Views/LargestFilesView.swift` | `Table` of the largest files, summary bar |
| `Views/SuggestionsView.swift` | Groups of suggested items, with a note on each group |
| `Model/Suggestions.swift` | Finds the suggested items in the results of a scan |
| `SpaciousDisk.xcodeproj` | Builds the app bundle, with the icon, the entitlements, and an ad-hoc signature |
| `App/` | Asset catalogue and entitlements |
| `scripts/make-app.sh` | Release build of the Xcode project, with the version from `component.yml` |
| `scripts/make-icon.swift` | Draws the app icon in every size |

---

## 6. Likely compile issues to check first

The first build found one error. `Section` in `SettingsView.swift` took a title and a footer, and SwiftUI has no such initialiser. The other rows compile with Xcode 27.3:

| Area | File | What to check |
|---|---|---|
| Liquid Glass APIs | `Theme/Palette.swift` | `glassEffect(_:in:)` and `.glassProminent` signatures against the installed SDK |
| `@Observable` + `@unchecked Sendable` + `weak var` | `Model/FileNode.swift` | Macro expansion with `@ObservationIgnored weak var parent` |
| Implicit `self` in `TaskGroup.addTask` | `Model/DiskScanner.swift` | May need `self.scanDirectoryAsync` |
| Sendability of the `Partial` tuple across the detached task | `Model/ScanModel.swift`, `DiskScanner.swift` | Warnings are fine in Swift 5 mode; errors aren't |
| `if let` inside `.toolbar {}` | `Views/ContentView.swift` | `ToolbarContentBuilder` support; switch to `if model != nil` if needed |
| `contextMenu(forSelectionType:)` placement | `ResultsView.swift`, `LargestFilesView.swift` | Must be attached directly to `List` / `Table` (it currently is) |
| `SectorMark(outerRadius:)` and `.cornerRadius` | `Views/UsageChart.swift` | Swift Charts API shape |
| `Tab("…", systemImage:)` without a selection | `Settings/SettingsView.swift` | macOS 15 `Tab` API |
| `Timer.publish` | `Views/SidebarView.swift` | `import Combine` is present |
| SF Symbol names | various | `sparkle.magnifyingglass`, `menubar.dock.rectangle`, `chevron.compact.right` |

---

## 7. Known limitations and refinement backlog

### Known limitations

- The first name of a hard-linked file carries its size, and the other names show 0. The scan reads folders in parallel, so that name can change between scans.
- Time Machine local snapshots have no item of their own. A disk scan counts them in "No permission or unidentified"
- If files share space, the found files can add up to more than Used. The app then shows their sum and neither of the two special items
- Not sandboxed, so not ready for the Mac App Store (would need security-scoped bookmarks)
- The list of skipped folders stops at 5,000. The `.failed` phase exists but is never set.

### Suggested refinements (priority order)

1. **Get it compiling** and fix any runtime layout issues in both themes
2. **Done in 0.5.0:** `.xcodeproj` for an asset catalogue, app icon, entitlements and a proper bundle ID
3. **Done in 0.6.0:** a count of skipped folders, with a notice about Full Disk Access
4. **Done in 0.7.0:** hover on the chart, linked to row highlighting
5. **Done in 0.8.0:** Quick Look with the spacebar
6. **Done in 0.9.0:** one count for each hard-linked file
7. **Done in 0.10.0:** a Suggestions view for five groups of large items
8. **Done in 0.11.0:** commands in the File and View menus
9. **Done in 0.12.0:** no animation while Reduce Motion is on
10. **Unit tests** for `DiskScanner` (temporary directory fixtures) and `FileNode.applyRemoval`
11. **Developer ID signing and notarisation** for distribution

---

## 8. Verification checklist

A ticked check has evidence from the agent's run on 2026-12-28. An open check needs a person at the Mac.

### Passed

- [x] `swift build` succeeds with no errors. CI uses Xcode 26.6, and the local build uses Xcode 27.3.
- [x] `./scripts/make-app.sh` builds an app that macOS opens as a foreground app with one window.
- [x] The model tests cover start, stop, and rescan. Stop keeps the earlier results.
- [x] Lists run biggest first, and the shares in a folder add up to 100%.
- [x] The model tests open a folder and go back. The model reports the right direction each time.
- [x] The largest-files list runs biggest first.
- [x] After a removal, the size and count change in every folder above the item. No test moves a file to the real Trash.
- [x] A release build scans 100,000 small files in about 0.2 s and peaks at 122 MB. The files sat in a temporary folder.

### Open for a person

- [ ] Look at the app icon in Finder and the Dock.
- [ ] Double-click the app in Finder. The Dock icon and the menu bar appear, and the window takes the focus.
- [ ] In **Settings**, choose each appearance. Every window changes at once, and **Automatic** follows the system.
- [ ] Quit and open the app again. The appearance stays.
- [ ] Scan Home. The progress moves, and **Stop** works.
- [ ] Open a folder and go back. The animation and the breadcrumbs match the direction.
- [ ] Point at a chart segment, a legend entry, and a row. Each one highlights the matching item. One click on a segment selects its row, and a double-click opens the folder.
- [ ] Select a file and press the spacebar. Quick Look opens, follows the selection, and closes on the next press.
- [ ] Scan Home and open **Suggestions**. The groups, notes, and sizes look right, and the app has selected nothing.
- [ ] Choose **Show in Finder**. Finder selects the file.
- [ ] Move a test file to the Trash. The app asks first, the file reaches the Trash, and the chart and the list update.
- [ ] Select an item and press `⌘⌫`. The app asks to move it to the Trash.
- [ ] Open the File and View menus before, during, and after a scan. The right commands are on, and each shortcut works.
- [ ] Without Full Disk Access, scan Home. A notice shows how many folders the scan skipped. Its button opens the Full Disk Access settings.
- [ ] Scan Macintosh HD. The total matches Used in the sidebar, and "No permission or unidentified" shrinks after the app gets Full Disk Access.
- [ ] Watch Activity Monitor during that scan. The memory use stays reasonable.
- [ ] Turn on Reduce Motion in System Settings while the app runs. Nothing slides, grows, or spins, and a scan still shows its progress.
- [ ] Scan Home without Full Disk Access. The sidebar, the chart, and the list with its scrollbar all stay in the window, also at the smallest size.
- [ ] Open a new window. The startup disk comes first in the sidebar, has its Finder name, and waits for a click on **Scan**.
- [ ] Scan the startup disk and choose **Show Folders** in the notice. The list shows both groups, and **Show in Finder** works from a right-click.
- [ ] Scan the startup disk, and then choose **Home**. The results appear at once, and the subtitle names the disk scan. A move to the Trash changes both.
- [ ] Scan the startup disk. The ring fills up, and the percentage grows from 0. A first scan of a folder shows a spinning ring instead.
- [ ] Move a test file to the Trash. A notice shows the size of the Trash, and **Open Trash** opens it in Finder. Empty the Trash and return to the app, and the notice goes away.
- [ ] Connect an external disk. It appears in the sidebar, the gauge follows it, and a scan works. Eject it during a scan, and the app goes back to the startup disk.
- [ ] Open **Largest Files** and set each part of the filter. The count and the table follow, and a hidden file leaves the selection. While you type, `⌘⌫` clears the text.
- [ ] Scan the startup disk, quit, and open the app again. The results come back with their date. A second scan shows arrows beside the items that changed.
- [ ] In **Settings**, turn off **Remember earlier scans**. The saved scans move to the Trash.
- [ ] Press `⌘T` in the **Folders** view. The treemap fills the window and follows a resize. Point, click, double-click, and right-click an area, and each one acts on the right item.
- [ ] Scan the startup disk and press `⌘4`. The **Statistics** view looks right. A click on a kind and a double-click on an extension list the matching files.
- [ ] Press `⌘F` after a scan and type a name. Results follow the typing, each menu narrows them, and a double-click opens the folder of a result.
- [ ] Open **Duplicates** and search Downloads. The groups look right. One copy in each group stays out of reach, and a move to the Trash takes only the selected copies.
- [ ] Press `⌥⌘T` in the **Folders** view. Folders expand in place, each column sorts every level, and the menu acts on items at any level.
- [ ] Press `⌘E` after a scan and save a report in each format. The CSV opens in Numbers, the HTML opens in Safari, and the PDF opens in Preview.
- [ ] Scan a folder twice, with a large new file between the scans. **Changes** lists the file, and the list still shows it after a restart of the app.
- [ ] Right-click a folder and choose **Leave Out of Scans**, then rescan. The folder stays out, a notice says so, and **Settings** lists the rule.
- [ ] Follow the README to scan from Terminal and on a schedule. The report appears, and the **Changes** view shows a scan that used `--remember`.
- [ ] In **Settings**, set the limit above the space left on a disk. The notice shows, **Hide** removes it, and the notification arrives once after you allow it.
- [ ] In the details, open a folder, select an item in it, and close the folder. **Move to Trash** in the File menu then turns grey.
- [ ] Turn on the notification in Settings for the first time and answer the question of macOS. If a disk is low, one notification follows.
- [ ] Look at both themes on macOS 26 or later, and on macOS 15 if one is available. Both look right.

---

## 9. Suggested opening prompt for Claude Code

```text
This is Spacious Disk, a SwiftUI macOS disk-usage analyser packaged as a Swift
Package. Read HANDOFF.md first.

1. Run `swift build` and fix all compile errors with minimal changes,
   keeping the existing architecture and design.
2. Run the app and work through the verification checklist in section 8.
3. Then propose which items from the refinement backlog in section 7 to do next.
```
