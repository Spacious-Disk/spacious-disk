---
title: "Verification Report - 0000020-disk-first"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.18.0"
---
# Verification Report - 0000020-disk-first

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `firstLocation` in `DiskFirstTests` |
| REQ-001 AC-2 | Unit test | verified | `realName` compares the name with the one that macOS gives |

## Limits of the evidence

- Nobody has looked at the new order of the sidebar.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
