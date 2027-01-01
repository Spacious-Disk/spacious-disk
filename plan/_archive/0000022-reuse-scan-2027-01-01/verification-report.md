---
title: "Verification Report - 0000022-reuse-scan"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.20.0"
---
# Verification Report - 0000022-reuse-scan

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `resultsAtOnce` and `openLocation` |
| REQ-001 AC-2 | Unit test | verified | `newestWins` |
| REQ-001 AC-3 | Unit test | verified | `topFolder` |
| REQ-002 AC-1 | Unit test | verified | `removal` runs from both sides |
| REQ-002 AC-2 | Unit test | verified | `folderGone` |

## Limits of the evidence

- The tests use small folders. Nobody has timed the switch to Home after a scan of a whole disk.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
