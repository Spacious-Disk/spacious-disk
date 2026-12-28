---
title: "Verification Report - 0000016-disk-total"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.14.0"
---
# Verification Report - 0000016-disk-total

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` and a scan of a temporary disk image | verified | The items add up to 95,883,264 bytes, which is the disk size minus Available |
| REQ-001 AC-2 | `swift test` | verified | A folder gets no disk figures and no Unknown item |
| REQ-001 AC-3 | `swift test` with a stand-in for the Trash | verified | The total stays at Used, and Unknown grows by the size of the item |
| REQ-002 AC-1 | `swift test` and a picture of the real window | verified | Unknown has its own segment, legend entry, and row |
| REQ-002 AC-2 | `swift test` and a read of each action | verified | Each action filters out the Unknown item |
| REQ-003 AC-1 | The disk image against `df`, and a picture of the sidebar | not-verifiable | Available matches `df` to the byte on the disk image. The picture does not show the text of the sidebar, so nobody has seen the new gauge. |

## Limits of the evidence

- The agent did not scan the startup disk, because the tests use temporary data only.
- Volumes that share one disk get one Used figure. The README says so.
- A network disk that does not respond could make the window wait. Nobody has tested this.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature changes one, for a scan of Macintosh HD.
