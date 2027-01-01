---
title: "Discovery - 0000024-trash-size"
summary: "Raw discovery findings for show what the trash holds."
---
# Discovery - 0000024-trash-size

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000024-trash-size`, cut from `origin/main` at 3137f11 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.21.0`
- Prior features (`plan/_archive/`): 0000001 to 0000023
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0024
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- Space comes back only after the user empties the Trash, and the app says so once, before a move.
- The Trash is the folder `.Trash` in Home. macOS keeps it closed without Full Disk Access.
- After a move, the space lands in the unidentified item of a disk scan.
