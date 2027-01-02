# Architecture

Spacious Disk is one macOS app with one component, `src/spacious`. Its manifest is `src/spacious/component.yml`.

## Parts

| Part | Files | Job |
|------|-------|-----|
| Bundle | `src/spacious/App` | Holds the icon and the entitlements for `SpaciousDisk.xcodeproj` |
| App entry | `SpaciousApp.swift`, `Model/CommandLine.swift` | Opens the windows and applies the appearance, or scans without a window (ADR-0038) |
| Model | `ScanModel.swift` and the files beside it | Finds disks (ADR-0026), scans, holds the results, finds suggestions, and moves items to the Trash |
| Settings | `AppSettings.swift`, `SettingsView.swift` | Names the preferences and shows them |
| Theme | `Palette.swift`, `Motion.swift` | Holds the colours, the Liquid Glass fallback, and the Reduce Motion rule |
| Views | `ContentView.swift` and the files beside it | Show the sidebar, the scan, and the results |

Each window has a `SessionStore`, which keeps one `ScanModel` for each `Location`. A location inside a newer scan shares its tree (ADR-0023). It opens on the startup disk. The results accept any height, so they can't stretch the window (ADR-0016).

## Scan flow

```mermaid
flowchart LR
    V[Views] -->|start| M[ScanModel]
    M -->|detached task| S[DiskScanner]
    S -->|adds counts| P[ScanProgress]
    M -->|reads every 120 ms| P
    S -->|returns| T[FileNode tree and LargeFile list]
    T --> M
    M --> V
```

1. `ScanModel` reads `ScanOptions`, estimates the total (ADR-0024, ADR-0029), and starts `DiskScanner` off the main actor.
2. `DiskScanner` reads folders in parallel down to two levels below the root.
3. It measures allocated size. It skips symbolic links, mounted volumes, and the second name of the startup disk (ADR-0018). It also skips what the user excludes (ADR-0037). It counts each hard-linked file once.
4. Each folder keeps its largest children, up to `childLimit`. During the scan, it folds the rest into one aggregate entry. Files share the URL of their folder (ADR-0019).
5. The scan keeps the largest files, up to `largestFilesLimit`. A filter narrows this list (ADR-0027). A tally counts every file by extension and age (ADR-0031).
6. `Suggestions` searches the finished tree for five kinds of large item. ADR-0013 lists the rules.
7. For a whole disk, `ScanModel` sets the total to Used. One item holds the macOS volumes, and another fills the gap (ADR-0017, ADR-0020).

If a folder refuses a read, the scan gives it size 0 and keeps the reason (ADR-0022).

## Chart and list

`ChartSlices` holds the segments of the ring chart. `FolderBrowser` keeps one hover state for the chart, the legend, and the list.
`TreemapView` draws nested areas in one canvas (ADR-0030). `DetailsView` shows every level in one table (ADR-0034).

`ScanSearch` searches a flat list of the tree off the main actor (ADR-0032).

`DuplicateSearch` compares files by size, sample, and digest. Before each move, it checks that one unchanged copy stays (ADR-0033).

`Report` holds the results of one folder and writes them as CSV, HTML, or PDF (ADR-0035).

`SpaceAlert` checks the disks every 5 minutes for a lack of space (ADR-0039).

`MenuCommands.swift` holds every shortcut.

## Trash flow

1. `ResultsView` asks the user to confirm, unless the user turned off `confirmTrash`.
2. `ScanModel` calls `trashItem`. The app removes files no other way. Tests replace this call and leave the real Trash alone.
3. `applyRemoval` drops the item from the tree. If an aggregate entry holds the item, that entry shrinks instead. A closed row leaves the selection first (ADR-0040). Each folder above the item shrinks, and the Trash in the tree grows. The app measures the Trash again when the user returns to it (ADR-0025).
4. If macOS refuses a move, the app lists the item and the error.

## Data ownership

| Data | Owner | Where it lives |
|------|-------|----------------|
| Preferences | `src/spacious` | `UserDefaults`, as `src/spacious/docs/data-contract.md` describes |
| Scan results | `src/spacious` | Memory, and private files for the last scan (ADR-0028) and the history (ADR-0036) of each location |
| Files on disk | The user | The app reads their metadata, reads their content to find duplicates, and moves them to the Trash on request |

## External dependencies

The app uses Apple frameworks only. It has no third-party package and calls no network service.
