---
title: "Verification Report - 0000015-results-scrollbars"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.13.0"
---
# Verification Report - 0000015-results-scrollbars

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` and a real window with a temporary folder | verified | Each list and its scrollbar stay inside the window in all three views |
| REQ-001 AC-2 | The same window at two sizes | verified | The split view is as tall as the window. Before the fix it grew to 2,343 points in a window of 760. |
| REQ-001 AC-3 | Picture of the same window | verified | The notice shows its full text on two lines |
| REQ-002 AC-1 | The same window at its smallest size | verified | The chart card ends inside the window and scrolls |
| REQ-002 AC-2 | Picture of the window at its default size | verified | The chart and its legend look as before |

## Limits of the evidence

- The program ran the real views in a test window and not in the app itself.
- Nobody has repeated the Home scan that showed the fault.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for a scan of Home.
