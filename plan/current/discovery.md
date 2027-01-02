---
title: "Discovery - 0000029-treemap"
summary: "Raw discovery findings for show folders as a treemap."
---
# Discovery - 0000029-treemap

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000029-treemap`, cut from `origin/main` at 29d648e |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.26.0`
- Prior features (`plan/_archive/`): 0000001 to 0000028
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0029
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize shows a treemap beside its tree in every edition.
- `FolderBrowser` shows one level at a time, so a large file four levels down stays out of sight.
