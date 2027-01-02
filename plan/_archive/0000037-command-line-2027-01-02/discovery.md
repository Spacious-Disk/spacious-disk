---
title: "Discovery - 0000037-command-line"
summary: "Raw discovery findings for scan from the command line."
---
# Discovery - 0000037-command-line

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000037-command-line`, cut from `origin/main` at ea0820e |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.34.0`
- Prior features (`plan/_archive/`): 0000001 to 0000036
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0037
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- TreeSize Professional scans from the command line, and Windows runs it on a schedule.
- The app can already scan and write a report without a window.
