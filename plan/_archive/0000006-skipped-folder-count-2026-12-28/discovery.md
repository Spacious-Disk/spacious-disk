---
title: "Discovery - 0000006-skipped-folder-count"
summary: "Raw discovery findings for the skipped folder count."
---
# Discovery - 0000006-skipped-folder-count

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000006-skipped-folder-count`, cut from `origin/main` at e4b2833 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.5.0`
- Prior features (`plan/_archive/`): 0000001 to 0000005
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0008
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- `contents(of:)` turns every read error into an empty list, so nobody sees it.
- `FullDiskAccessHint` in `WelcomeView.swift` already opens the right settings page. Only the Macintosh HD location shows it.
- `ScanProgress` already carries counts from the scan to `ScanModel` across threads.
- Full Disk Access doesn't open a folder that belongs to another user.
