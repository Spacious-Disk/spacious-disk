---
title: "Verification Report - 0000006-skipped-folder-count"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.6.0"
---
# Verification Report - 0000006-skipped-folder-count

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` on locked temporary folders | verified | 3 locked folders at different depths give a count of 3 |
| REQ-001 AC-2 | `swift test` | verified | A readable, an empty, and a missing folder give 0 |
| REQ-001 AC-3 | `swift test` | verified | A stopped rescan keeps the count, and a full rescan resets it |
| REQ-002 AC-1 | `swift test` | verified | Counts of 0, 1, and 3 give the right text |
| REQ-002 AC-2 | Offscreen render of the notice | verified | The light image shows the count, the advice, and the button |

## Limits of the evidence

- The tests lock folders with file permissions. Nobody has tested the macOS privacy controls.
- The offscreen render draws glass text in black, so it proves nothing about dark mode.
- Nobody has clicked the button.
- The stop test cancels a scan right after its start.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the notice.
