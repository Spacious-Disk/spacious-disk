---
title: "Verification Report - 0000024-trash-size"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.22.0"
---
# Verification Report - 0000024-trash-size

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `size` in `TrashTests` |
| REQ-001 AC-2 | Unit test | verified | `move`, `loose`, and `shared` |
| REQ-002 AC-1 | Unit test | verified | `emptied` deletes a file from a made-up Trash |
| REQ-002 AC-2 | Unit test | verified | `closed` locks the made-up Trash |

## Limits of the evidence

- No test reads the real Trash. Nobody has seen the notice in the app.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
