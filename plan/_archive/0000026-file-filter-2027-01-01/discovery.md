---
title: "Discovery - 0000026-file-filter"
summary: "Raw discovery findings for filter the largest files."
---
# Discovery - 0000026-file-filter

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000026-file-filter`, cut from `origin/main` at 5d4f8b9 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.23.0`
- Prior features (`plan/_archive/`): 0000001 to 0000025
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0026
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The Largest Files view keeps up to 1,000 files and has no search.
- macOS knows the kind of a file from its extension.
- The table acts on its selection, so a hidden row must not stay selected.
