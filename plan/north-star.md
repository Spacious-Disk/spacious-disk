---
title: "North Star"
status: "achieved"
speed: "standard"
---
# North Star

> The human writes this file. A few loose lines are enough. The agent plans, builds, and merges features towards it without a human gate. The agent stops only for a real risk or a north-star conflict.

## Goal

Spacious Disk is an open source, native macOS disk-usage analyser written in SwiftUI. It scans a folder or disk and ranks the largest folders and files, biggest first, so the user can see where to free space. It feels native to macOS, with subtle colours, smooth animations, and light and dark themes that follow the system by default.

The source exists, but nobody has compiled it. `HANDOFF.md` holds the design, the architecture, the likely compile errors, and the refinement backlog. Work in this order:

1. Get the app to build and run, rename it to Spacious Disk, and add an MIT `LICENSE` in the name of Martin Mayer. `Package.swift` points at `Sources/Spacious`, but the source sits in `src/spacious`. Fix the compile errors with minimal changes.
2. Add the component manifest and docs for `src/spacious`, as a retrofit.
3. Add unit tests for `DiskScanner` and `FileNode.applyRemoval`.
4. Pass the verification checklist in section 8 of `HANDOFF.md`.
5. Work through the refinements in section 7 of `HANDOFF.md`, in their listed order.

The human extended the goal on January 2, 2027: "loop and improve aiming for a feature set as strong as treesize on Windows".

## Limits

- Keep the existing architecture and design. Use SwiftUI and Swift Charts.
- Support macOS 15 as the minimum, with Liquid Glass on macOS 26 and later.
- Never delete a file outright. Removal goes through the Trash.
- Tests use temporary folders only. They never scan or trash the human's own files.
- Keep the code in `src/spacious`. The rename covers the display name, the bundle ID, and the docs.
- Develop in the open. The repository `Spacious-Disk/spacious-disk` is public.
- Commit with the GitHub no-reply address, never a personal one.
- Leave Developer ID signing and notarisation to the human, because they need the human's Apple account.

## Quality bar

Pack defaults, plus:

- `swift build` and `swift test` pass with no errors.
- `./scripts/make-app.sh` produces an app that launches from Finder.
- A check that needs a human, such as a visual check or Full Disk Access, appears in the report as open. The agent never marks it as passed.

## Status

`status` in the front matter takes `active` or `achieved`. The agent sets `achieved` when the roadmap holds no planned feature. Set it back to `active`, and extend the goal, to restart the loop.

`speed` takes `standard` or `fast`. A missing or unknown value counts as `standard`.
