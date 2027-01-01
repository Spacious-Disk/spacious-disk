---
title: "Verification Report - 0000017-root-alias"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.15.0"
---
# Verification Report - 0000017-root-alias

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test`, which reads the names at the top of the disk | verified | Only `/.nofollow` matches the top folder |
| REQ-001 AC-2 | `swift test` | verified | A folder with the name `.nofollow` in a temporary folder stays in the scan |
| REQ-001 AC-3 | A scan of Macintosh HD in a test window with the app's own code | verified | The total is 487,835,598,848 bytes, the same as Used. Unknown holds 98,675,441,664 bytes. |

## Limits of the evidence

- The test window uses the views and the scanner of the app, but not the app bundle.
- The check covers the top level only. The agent found no repeat below it on this Mac.
- A scan of this disk peaks at about 1.6 GB to 2.2 GB of memory. This change does not lower it.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
