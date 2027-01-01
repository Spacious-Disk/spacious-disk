---
title: "Discovery - 0000027-saved-scans"
summary: "Raw discovery findings for remember the last scan."
---
# Discovery - 0000027-saved-scans

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000027-saved-scans`, cut from `origin/main` at 1624969 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.24.0`
- Prior features (`plan/_archive/`): 0000001 to 0000026
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0027
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The app keeps scan results in memory only, so a restart loses them.
- A full disk scan takes minutes.
- The data contract says that the app never writes results to disk, so this feature changes the contract.
