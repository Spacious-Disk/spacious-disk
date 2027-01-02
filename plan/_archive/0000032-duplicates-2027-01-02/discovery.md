---
title: "Discovery - 0000032-duplicates"
summary: "Raw discovery findings for find duplicate files."
---
# Discovery - 0000032-duplicates

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000032-duplicates`, cut from `origin/main` at 8d76fd8 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.29.0`
- Prior features (`plan/_archive/`): 0000001 to 0000031
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0032
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize Personal and Professional find duplicate files by content.
- Finder makes clones on APFS. A clone shares its blocks with the original until one of them changes.
- The tree folds small items away, so a crowded photo folder hides most of its files.
