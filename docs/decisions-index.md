# Decisions Index

> This doc lists each decision record in `docs/adr/`.

## All decision records

| ADR | Title | Status |
|-----|-------|--------|
| [ADR-0001](adr/0001-roadmap-split.md) | Split the north star into twelve features | accepted |
| [ADR-0002](adr/0002-name-and-open-source.md) | Name the app Spacious Disk and release it under MIT | accepted |
| [ADR-0003](adr/0003-bundle-id-and-names.md) | Set the bundle ID and keep the target name | accepted |
| [ADR-0004](adr/0004-component-manifest.md) | Describe the app as one component that sets the version | accepted |
| [ADR-0005](adr/0005-unit-test-setup.md) | Test with Swift Testing and a macOS CI job | accepted |
| [ADR-0006](adr/0006-removal-and-aggregates.md) | Lower the aggregate entry when a removal hits a hidden item | accepted |
| [ADR-0007](adr/0007-replaceable-move.md) | Let a test replace the move to the Trash | accepted |
| [ADR-0008](adr/0008-xcode-project.md) | Build the bundle from an Xcode project and keep the package | accepted |
| [ADR-0009](adr/0009-count-skipped-folders.md) | Count unreadable folders and show one notice | accepted |
| [ADR-0010](adr/0010-chart-hit-test.md) | Find the chart segment under the pointer with angle maths | accepted |
| [ADR-0011](adr/0011-quick-look.md) | Preview files with the SwiftUI Quick Look modifier | accepted |
| [ADR-0012](adr/0012-count-hard-links-once.md) | Count each hard-linked file once per scan | accepted |
| [ADR-0013](adr/0013-suggestions.md) | Suggest items from five known places | accepted |
| [ADR-0014](adr/0014-menu-commands.md) | Drive the front window from the menu bar | accepted |
| [ADR-0015](adr/0015-reduce-motion.md) | Stop all motion with one rule per window | accepted |
| [ADR-0016](adr/0016-results-layout.md) | Stop the detail view from setting the window height | accepted |
| [ADR-0017](adr/0017-disk-total.md) | Start a disk scan from the used space | accepted |
| [ADR-0018](adr/0018-root-alias.md) | Skip the second name of the startup disk | accepted |
| [ADR-0019](adr/0019-scan-memory.md) | Share one folder URL between the files in it | accepted |
| [ADR-0020](adr/0020-system-volumes.md) | Show the macOS system volumes as one item | accepted |
| [ADR-0021](adr/0021-disk-first.md) | Open on the startup disk | accepted |
| [ADR-0022](adr/0022-skipped-folders.md) | Name the skipped folders in two groups | accepted |
| [ADR-0023](adr/0023-reuse-scan.md) | Share one tree between locations | accepted |
| [ADR-0024](adr/0024-scan-progress.md) | Estimate the progress from the used space | accepted |
| [ADR-0025](adr/0025-trash-size.md) | Show the Trash but never empty it | accepted |
| [ADR-0026](adr/0026-external-disks.md) | List local disks that the user can change | accepted |
| [ADR-0027](adr/0027-file-filter.md) | Filter only the files that the scan kept | accepted |
| [ADR-0028](adr/0028-saved-scans.md) | Save the last scan of each location | accepted |
| [ADR-0029](adr/0029-progress-finish.md) | Show a full ring when the scan ends | accepted |
| [ADR-0030](adr/0030-treemap.md) | Draw the treemap in one canvas | accepted |
| [ADR-0031](adr/0031-statistics.md) | Count types and ages during the scan | accepted |
| [ADR-0032](adr/0032-scan-search.md) | Search the tree in memory | accepted |
| [ADR-0033](adr/0033-duplicates.md) | Find duplicates by content and protect one copy | accepted |
| [ADR-0034](adr/0034-details-tree.md) | Add the tree as a third style of the Folders view | accepted |
| [ADR-0035](adr/0035-exports.md) | Write reports without a library | accepted |
| [ADR-0036](adr/0036-scan-history.md) | Keep up to 10 scans of each location | accepted |
| [ADR-0037](adr/0037-exclusions.md) | Leave out items by path or by name | accepted |
| [ADR-0038](adr/0038-command-line.md) | Let the app run as a command | accepted |
| [ADR-0039](adr/0039-space-alert.md) | Warn about a low disk while the app runs | accepted |
| [ADR-0040](adr/0040-review-fixes.md) | Clear the selection when a row closes | accepted |

## Status key

| Status | Meaning |
|--------|---------|
| accepted | The decision stands |
| superseded | A later ADR replaces it |
