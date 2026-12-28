---
title: "Verification Report - 0000007-chart-hover-selection"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.7.0"
---
# Verification Report - 0000007-chart-hover-selection

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` | verified | 6 points around the ring give the right segment |
| REQ-001 AC-2 | `swift test` | verified | The hole, the corners, and an empty folder give no segment |
| REQ-001 AC-3 | Offscreen render of the chart | verified | 345 of 347 coloured points match. The other two sit within one degree of an edge. |
| REQ-002 AC-1 | `swift test` | verified | Eight rows have their own segment, and two share the grey one |
| REQ-002 AC-2 | `swift test` | verified | The item under the pointer wins over the selected row |

## Limits of the evidence

- Nobody has moved a real pointer over the chart.
- No test covers the link between the pointer events and the highlight.
- No test covers the click or the double-click.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for hover and clicks.
