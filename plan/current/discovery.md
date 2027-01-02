---
title: "Discovery - 0000030-statistics"
summary: "Raw discovery findings for break a scan down by type and age."
---
# Discovery - 0000030-statistics

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000030-statistics`, cut from `origin/main` at 68f1646 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.27.0`
- Prior features (`plan/_archive/`): 0000001 to 0000029
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0030
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize groups files by extension and by age.
- The tree folds the smallest items of a crowded folder, so a count from the tree misses files.
