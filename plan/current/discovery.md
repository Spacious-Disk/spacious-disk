---
title: "Discovery - 0000015-results-scrollbars"
summary: "Raw discovery findings for the results layout fix."
---
# Discovery - 0000015-results-scrollbars

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000015-results-scrollbars`, cut from `origin/main` at 9f3e162 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.12.0`
- Prior features (`plan/_archive/`): 0000001 to 0000012
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0015
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The agent reproduced the fault with a temporary folder that holds three locked folders.
- The split view grew to 2,343 points in a window of 760 points.
- The skipped-folder notice from 0000006 causes it. At a width of zero, its full text needs one line for each character.
- SwiftUI uses that height as the minimum height of the whole split view.
- At the smallest window, the chart and its legend also need 22 points more than the window has.
- All three result views have the fault.
