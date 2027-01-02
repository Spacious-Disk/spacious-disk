---
title: "Discovery - 0000031-scan-search"
summary: "Raw discovery findings for search the whole scan."
---
# Discovery - 0000031-scan-search

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000031-scan-search`, cut from `origin/main` at e45201f |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.28.0`
- Prior features (`plan/_archive/`): 0000001 to 0000030
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0031
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The filter in Largest Files covers 200 files by default.
- TreeSize searches by name, wildcard, regular expression, size, type, and age.
