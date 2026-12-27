---
title: "Discovery - 0000001-build-and-run"
summary: "Raw discovery findings for the first build of Spacious Disk."
---
# Discovery - 0000001-build-and-run

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `retrofit` |
| Detection signal | `src/spacious` holds source, with no archive and no overrides |
| Git pre-flight | `feat/0000001-build-and-run`, cut from `origin/main` at 7b98589 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Retrofit

- Suggested version and source markers: `0.1.0`. No git tag exists. `scripts/make-app.sh` claims 1.0, but nobody has released the app.
- Entry points / stack: `src/spacious/SpaciousApp.swift` holds `@main`. The stack is Swift 6 tools in Swift 5 mode, SwiftUI, and Swift Charts.
- Candidate components: one, `spacious`.
- Data ownership: `spacious` owns its preferences in `UserDefaults`. It keeps scan results in memory only.
- API contracts: none.
- Existing patterns: `ScanModel` runs `DiskScanner` in a detached task and polls `ScanProgress`. Removal goes through `FileManager.trashItem`.
- Tech debt surfaced:
  - `Package.swift` points at `Sources/Spacious`, which does not exist.
  - `SettingsView.swift` line 134 fails to compile. `Section` has no initialiser that takes a title and a footer.
  - No tests, no component manifest, and no app icon exist. Later roadmap rows cover all three.
  - `HANDOFF.md` and `README.md` fail the prose check, and no prose baseline exists.

## Toolchain

- The Mac runs macOS 27.2.1 with Xcode 27.3 and Swift 6.4.2.
- The active developer directory is the Command Line Tools. Its toolchain lacks the `SwiftUIMacros` plugin, so `swift build` fails there.
- With `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer`, a scratch copy with the two fixes builds with no errors.
- CI has no Swift job.
