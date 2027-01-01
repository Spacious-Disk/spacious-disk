---
title: "Discovery - 0000020-disk-first"
summary: "Raw discovery findings for start on the startup disk."
---
# Discovery - 0000020-disk-first

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000020-disk-first`, cut from `origin/main` at f063a9b |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.17.0`
- Prior features (`plan/_archive/`): 0000001 to 0000019
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0020
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- `ContentView` opens on Home.
- The sidebar lists the disk below five folders.
- `Location` and `FileNode` hold the fixed name "Macintosh HD".
