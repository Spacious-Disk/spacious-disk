---
title: "Discovery - 0000025-external-disks"
summary: "Raw discovery findings for list external disks."
---
# Discovery - 0000025-external-disks

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000025-external-disks`, cut from `origin/main` at aaf9d2e |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.22.0`
- Prior features (`plan/_archive/`): 0000001 to 0000024
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0025
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The sidebar lists the startup disk only. An external disk needs the folder picker.
- A scan of a folder at the top of a disk already shows Used and Available.
- Disk images of installers appear as read-only disks.
