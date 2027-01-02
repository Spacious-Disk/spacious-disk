---
title: "Discovery - 0000033-details-tree"
summary: "Raw discovery findings for show a details tree."
---
# Discovery - 0000033-details-tree

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000033-details-tree`, cut from `origin/main` at 847576a |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.30.0`
- Prior features (`plan/_archive/`): 0000001 to 0000032
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0033
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The main view of TreeSize is a tree with columns that the user can expand and sort.
- The list shows one level and always sorts by size.
