---
title: "Discovery - 0000036-exclusions"
summary: "Raw discovery findings for leave folders and names out of a scan."
---
# Discovery - 0000036-exclusions

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000036-exclusions`, cut from `origin/main` at 6993bd2 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.33.0`
- Prior features (`plan/_archive/`): 0000001 to 0000035
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0036
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize skips folders and name patterns that the user lists.
- A scan reads each folder name already, so a check of the name costs little.
