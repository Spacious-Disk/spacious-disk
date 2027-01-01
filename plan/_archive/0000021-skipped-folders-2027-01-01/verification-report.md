---
title: "Verification Report - 0000021-skipped-folders"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.19.0"
---
# Verification Report - 0000021-skipped-folders

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `paths` locks two folders in a temporary folder |
| REQ-001 AC-2 | Unit test | verified | `groups` uses the two POSIX codes |
| REQ-001 AC-3 | Unit test | verified | `limit` records 5,010 folders |

## Limits of the evidence

- Nobody has opened the list in the app.
- The privacy block in the test is a made-up error.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
