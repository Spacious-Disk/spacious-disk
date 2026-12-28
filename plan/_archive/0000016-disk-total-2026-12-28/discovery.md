---
title: "Discovery - 0000016-disk-total"
summary: "Raw discovery findings for the disk total."
---
# Discovery - 0000016-disk-total

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000016-disk-total`, cut from `origin/main` at 7f92687 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.13.0`
- Prior features (`plan/_archive/`): 0000001 to 0000015
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0016
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The app adds up only the files that it found, so a disk scan shows too little.
- `VolumeInfo` holds the disk size, but only the sidebar gauge uses it.
- The gauge counts files that macOS can clear as available.
- A scan of the startup disk covers two volumes that share one pool of space with others.
