---
title: "Verification Report - 0000025-external-disks"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.23.0"
---
# Verification Report - 0000025-external-disks

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test and a real volume | verified | `rightDisks`, and a 20 MB test image that the agent mounted |
| REQ-001 AC-2 | Unit test | verified | `goneDisk` checks the store. Nobody has ejected a disk with the app open |
| REQ-001 AC-3 | Unit test | verified | `sameDisk` |

## Limits of the evidence

- The agent mounted its own test image, once hidden and once visible. The list left out the hidden one.
- Nobody has connected a real external disk.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
