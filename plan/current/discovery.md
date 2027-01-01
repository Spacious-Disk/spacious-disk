---
title: "Discovery - 0000023-scan-progress"
summary: "Raw discovery findings for show how far a scan is."
---
# Discovery - 0000023-scan-progress

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000023-scan-progress`, cut from `origin/main` at f96e9c5 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.20.0`
- Prior features (`plan/_archive/`): 0000001 to 0000022
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0023
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- A scan of Macintosh HD took 139 seconds, and the ring spins without an end in sight.
- The app can read Used before a scan. The space of the macOS volumes is not part of the scan.
- A rescan can use the total of the scan before it.
