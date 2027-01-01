---
title: "Discovery - 0000022-reuse-scan"
summary: "Raw discovery findings for reuse a disk scan for its folders."
---
# Discovery - 0000022-reuse-scan

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000022-reuse-scan`, cut from `origin/main` at 5a30258 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.19.0`
- Prior features (`plan/_archive/`): 0000001 to 0000021
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0022
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- `SessionStore` keeps one `ScanModel` for each location, and no model knows about the others.
- After a disk scan, a click on Home asks for a second scan of the same files.
- Each folder in the tree already holds its own items.
