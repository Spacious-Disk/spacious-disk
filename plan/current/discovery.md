---
title: "Discovery - 0000019-system-volumes"
summary: "Raw discovery findings for system volumes in a disk scan."
---
# Discovery - 0000019-system-volumes

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000019-system-volumes`, cut from `origin/main` at 585f094 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.16.0`
- Prior features (`plan/_archive/`): 0000001 to 0000018
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0019
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- On this Mac, Unknown was 79.71 GB. Preboot, swap, Recovery, and Update held 41.8 GB of it.
- macOS reports the space of each volume through `getattrlist`, with no extra access.
- The scan skips mounted volumes, so their space landed in Unknown.
