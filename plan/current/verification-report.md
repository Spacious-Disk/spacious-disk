---
title: "Verification Report - 0000030-statistics"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.28.0"
---
# Verification Report - 0000030-statistics

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `allFiles` and `bundle` in `StatisticsTests` |
| REQ-001 AC-2 | Unit test | verified | `ages` |
| REQ-001 AC-3 | Unit test | verified | `saved` |
| REQ-002 AC-1 | Unit test | verified | `model` |
| REQ-002 AC-2 | Unit test | verified | `shared` and `model` |

## Limits of the evidence

- The agent rendered the view offscreen. Nobody has clicked it in the app.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
