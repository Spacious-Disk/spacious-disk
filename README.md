# Spacious Disk

Spacious Disk is a native macOS disk-usage analyser written in SwiftUI. It scans a folder or disk and ranks the largest items first, so you can see where to free space.

## Requirements

- macOS 15 Sequoia or later. macOS 26 and later show Liquid Glass, and macOS 15 shows a material fallback.
- Xcode 26 or later. The `glassEffect` APIs need the macOS 26 SDK.

## Build and run

Run these commands from the repository root:

- To run the app from a terminal, run `swift run -c release`.
- To build the app, run `./scripts/make-app.sh`. The script creates `build/Spacious Disk.app` for Apple silicon and Intel, with an ad-hoc signature.
- To use Xcode, open `SpaciousDisk.xcodeproj`, choose the **Spacious Disk** scheme and **My Mac**, then press ⌘R.

If the build reports a missing `SwiftUIMacros` plugin, or `xcodebuild` asks for Xcode, your Mac uses the Command Line Tools. Select the Xcode toolchain first:

```bash
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
```

## Test

To run the unit tests, run `swift test`. The tests build their own temporary folders and never touch your files. CI runs them on macOS for each pull request.

## Grant access to protected folders

macOS protects folders such as Mail and Safari. To scan them:

1. Open **System Settings > Privacy & Security > Full Disk Access**.
2. Turn on access for Spacious Disk. If you run the app from Xcode or a terminal, turn it on for that app instead.

## Features

- The app opens on your startup disk, so one click scans all of it.
- The sidebar lists the startup disk, each connected disk that you can change, common locations, and any folder you choose with ⌘O.
- A gauge shows the Used and Available space on the selected disk. For a folder, it shows the startup disk.
- A scan of a whole disk accounts for all its Used space. For Macintosh HD, **macOS system volumes** holds the startup, swap, update, and Recovery files. **No permission or unidentified** holds the rest.
- The scan measures allocated size, which is the space a file uses on disk. It shows live counts, and ⌘. stops it. A disk scan or a rescan also shows roughly how far it is, and its ring ends full.
- The **Folders** view shows a ranked list and a ring chart of the top eight items. Double-click a folder to open it, and press ⌘↑ to go up one level.
- Point at a chart segment to highlight its row, or at a row to highlight its segment. Click a segment to select its row.
- A treemap shows up to four levels of a folder at once. Press ⌘T to switch between the list and the treemap. Double-click an area to open its folder.
- The details show every level in one table. Press ⌥⌘T, expand folders in place, and click a column to sort each level.
- The **Largest Files** view lists the biggest files anywhere in the scan. Filter them by name or folder, kind, and time since the last change.
- The **Suggestions** view groups large items that people often remove, such as caches and old downloads. The app removes nothing by itself.
- The **Statistics** view shows the space of each kind, age group, and extension over every file. Click a kind, or double-click an extension, to list its largest files.
- You can save a report of the scan or of the open folder as CSV, HTML, or PDF. Press ⌘E, then choose the format, the levels, and the smallest item.
- The **Search** view finds files and folders anywhere in the scan. Press ⌘F, then type a part of a name, a pattern with wildcards, or a regular expression. You can also narrow it by size, kind, and age.
- The **Duplicates** view finds files with the same content. It tells you which copies share their space, so their removal frees nothing. One copy in each group always stays.
- Select an item and press the spacebar to preview it with Quick Look. Press it again to close the preview.
- Right-click an item to show it in Finder or move it to the Trash. After a move, the sizes update in place. A notice shows what the Trash holds, and **Open Trash** takes you to Finder to empty it.
- If the scan can't read some folders, a notice shows how many. **Show Folders** lists them, and **Open Settings** opens the Full Disk Access settings.
- The **File** and **View** menus hold every command and its shortcut. For example, ⌘R scans, ⌘1 to ⌘7 switch views, and ⌘⌫ moves the selection to the Trash.
- After a second scan, arrows show which items grew or shrank by 10 MB or more.
- A notice warns you when a disk has less than 10 GB left, or less than a tenth of a small disk. The app checks while it runs.
- If you turn on **Reduce Motion** in System Settings, the app shows each change without movement.
- The app remembers the last scan of each location and shows its date. After a disk scan, Home and the other locations show their part of it at once.
- The app keeps up to 10 scans of each location. The **Changes** view charts the size over time and lists what is new, gone, grown, or shrunk since the scan that you pick.

## Scan from Terminal

The program in the app bundle also scans without a window:

```bash
"/Applications/Spacious Disk.app/Contents/MacOS/Spacious" scan ~/Downloads --output ~/Desktop/downloads.csv
```

- Without `--output`, the report goes to the terminal as text.
- The extension of the file sets the format: `.csv`, `.html`, `.pdf`, or `.txt`.
- The command never overwrites a file, unless you add `--replace`.
- With `--remember`, the scan joins the history that the **Changes** view shows.
- `--help` lists every option.

To scan on a schedule, let launchd run the command:

1. Save this file as `~/Library/LaunchAgents/com.example.weekly-scan.plist`. It scans the startup disk each Monday at 9:00.

   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
   <plist version="1.0">
   <dict>
       <key>Label</key>
       <string>com.example.weekly-scan</string>
       <key>ProgramArguments</key>
       <array>
           <string>/Applications/Spacious Disk.app/Contents/MacOS/Spacious</string>
           <string>scan</string>
           <string>/</string>
           <string>--remember</string>
           <string>--replace</string>
           <string>--output</string>
           <string>/Users/Shared/weekly-scan.html</string>
       </array>
       <key>StartCalendarInterval</key>
       <dict>
           <key>Weekday</key>
           <integer>1</integer>
           <key>Hour</key>
           <integer>9</integer>
       </dict>
   </dict>
   </plist>
   ```

2. Run `launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.example.weekly-scan.plist`.

To stop the schedule, run `launchctl bootout gui/$(id -u)/com.example.weekly-scan`.

## Settings

Press ⌘, to open the settings:

- **Appearance** follows the system by default. You can also choose **Light** or **Dark**.
- You can turn off the question before a move to the Trash.
- **Warn when a disk has less than** sets the limit for that notice. You can also turn on a notification.
- **Exclusions** lists folders and names that each scan leaves out, such as `node_modules` or `*.tmp`. The results say how many items the scan left out.
- **Remember earlier scans** keeps the names and sizes of items from 1 MB in private files on your Mac. It covers up to 10 scans of each location. If you turn it off, the saved scans move to the Trash. The app never saves a scan of an external disk.
- The scan includes hidden files by default, because the hidden `~/Library` folder often takes up a lot of space.
- The scan treats apps and bundles as single items by default, as Finder does.
- You can set how many items each folder lists and how many large files the scan keeps.

## Project layout

```
src/spacious/
├── App/                     Icon and entitlements
├── SpaciousApp.swift        App entry, Settings scene, appearance handling
├── Model/
│   ├── FileNode.swift       Observable tree node and LargeFile
│   ├── Disks.swift          Connected disks for the sidebar
│   ├── DiskScanner.swift    Concurrent directory walker
│   ├── CommandLine.swift    Scan without a window
│   ├── Duplicates.swift     Search for files with the same content
│   ├── Exclusions.swift     Rules for what a scan leaves out
│   ├── FileFilter.swift     Filter for the largest files
│   ├── Report.swift         Report as CSV, HTML, or PDF
│   ├── SavedScan.swift      Last scan of each location, on disk
│   ├── Treemap.swift        Areas of the treemap
│   ├── ScanStatistics.swift Files by extension and age
│   ├── SpaceAlert.swift     Warning about a disk with little space
│   ├── ScanHistory.swift    Earlier scans, and the changes between two scans
│   ├── ScanSearch.swift     Search over the tree
│   └── ScanModel.swift      Per-location scan state, navigation, Trash
├── Settings/
│   ├── AppSettings.swift    Keys, Appearance, ScanOptions
│   └── SettingsView.swift   General and Scanning tabs
├── Theme/                   Colours, backdrop, glass helpers, Reduce Motion rule
└── Views/                   Content, sidebar, welcome, scanning, results, chart, rows, table
```

To change the icon, edit `scripts/make-icon.swift`. Then run `swift scripts/make-icon.swift` from the repository root.

The [architecture page](docs/architecture.md) explains the parts of the app. The [handoff notes](HANDOFF.md) describe the design.

## Known limitations

- If you add an exclusion between two scans, the **Changes** view lists the folder as gone.
- A PDF report lists the 200 largest folders and the 100 largest files. A CSV report holds every item that the scan keeps and your choices allow.
- The search for duplicates leaves out the Library, hidden folders, and system folders, unless you include them. It never looks inside a bundle or the Trash, and it never downloads a file from iCloud.
- A search covers the items that the scan kept. It can't find the small items that a crowded folder groups together.
- The notice about the Trash covers the startup disk only. Each external disk has a Trash of its own.
- The sidebar leaves out network disks and read-only disks. To scan one, press ⌘O.
- A hard-linked file adds its size once. If you move that name to the Trash, the total of a folder scan drops until the next scan. The other names still use the space.
- Time Machine local snapshots and protected folders count towards **No permission or unidentified** in a disk scan. A folder scan leaves them out.
- Volumes can share the space of one disk. **Used** then covers them all. Files on a volume that you added count towards **No permission or unidentified**.
- **Available** can be lower than the figure in Finder, which also counts files that macOS can clear.
- The app has no sandbox, so the Mac App Store would not accept it.

## Licence

Spacious Disk uses the [MIT licence](LICENSE).
