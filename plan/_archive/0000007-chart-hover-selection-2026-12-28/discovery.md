---
title: "Discovery - 0000007-chart-hover-selection"
summary: "Raw discovery findings for the chart hover."
---
# Discovery - 0000007-chart-hover-selection

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000007-chart-hover-selection`, cut from `origin/main` at b95d747 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.6.0`
- Prior features (`plan/_archive/`): 0000001 to 0000006
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0009
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- `chartAngleSelection` reacts to a click on macOS and not to hover.
- The first segment starts at the top, and the rest follow clockwise.
- The chart shows the top eight items. One grey segment stands for the rest.
- A click on a segment changes the chart but never selects the row.
