---
title: "Verification Report - 0000038-space-alert"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.36.0"
---
# Verification Report - 0000038-space-alert

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test and a rendered picture | verified | `once` in `SpaceAlertTests`, and a picture of the notice |
| REQ-001 AC-2 | Unit test | verified | `once` and `hide` |
| REQ-001 AC-3 | Unit test | verified | `limit` |

## Limits of the evidence

- The tests replace the notification of macOS. Nobody has seen a real one.
- The agent rendered the notice with a made-up disk.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
