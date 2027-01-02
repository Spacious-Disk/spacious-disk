---
title: "Discovery - 0000034-exports"
summary: "Raw discovery findings for export a report."
---
# Discovery - 0000034-exports

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000034-exports`, cut from `origin/main` at 5414299 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.31.0`
- Prior features (`plan/_archive/`): 0000001 to 0000033
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0034
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize exports to PDF in every edition, and to Excel, CSV, and HTML in the paid ones.
- A spreadsheet can run a cell that starts with an equals sign as a formula.
