---
title: "Verification Report - 0000019-system-volumes"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.17.0"
---
# Verification Report - 0000019-system-volumes

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` with made-up sizes | verified | 600, 300, and 100 add up to Used, and each special item has its own segment and no action |
| REQ-001 AC-2 | `swift test` with a made-up list of volumes, and a command-line program on this Mac | verified | The list holds VM, Preboot, and Recovery only. On this Mac, the sum is 39,666,827,264 bytes, and `diskutil` and `getattrlist` give the same sizes for each volume. |
| REQ-001 AC-3 | `swift test` | verified | The volumes item shrinks to the gap, and the items add up |

## Limits of the evidence

- Nobody has looked at the two new rows, the chart, or the help text in the app.
- Nobody has scanned Macintosh HD with this version.
- The agent could not see what fills the unidentified item, because those folders are closed to it.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
