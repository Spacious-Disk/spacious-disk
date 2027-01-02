---
title: "Discovery - 0000035-scan-history"
summary: "Raw discovery findings for keep a history of scans."
---
# Discovery - 0000035-scan-history

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000035-scan-history`, cut from `origin/main` at 80406b3 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.32.0`
- Prior features (`plan/_archive/`): 0000001 to 0000034
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0035
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize keeps snapshots and compares any of them with the current state.
- The app keeps one scan, so a restart loses the comparison with the scan before it.
