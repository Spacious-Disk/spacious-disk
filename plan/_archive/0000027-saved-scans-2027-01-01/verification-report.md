---
title: "Verification Report - 0000027-saved-scans"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.25.0"
---
# Verification Report - 0000027-saved-scans

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test and a real scan | verified | `restart` and `disk`. A scan of the startup disk came back in 0.2 s |
| REQ-001 AC-2 | Unit test | verified | `move` |
| REQ-001 AC-3 | Unit test | verified | `damaged` and `wrongParent` |
| REQ-002 AC-1 | Unit test | verified | `discard` and `notKept` |
| REQ-003 AC-1 | Unit test | verified | `changes`, with and without a restart |
| REQ-003 AC-2 | Unit test | verified | `changes` checks a new file of 12 MB |

## Limits of the evidence

- The real scan ran in a command-line program without a window, and the agent deleted its saved file.
- Nobody has restarted the app or used the setting.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
