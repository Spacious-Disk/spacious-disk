---
title: "Verification Report - 0000032-duplicates"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.30.0"
---
# Verification Report - 0000032-duplicates

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `content` and `leftOut` in `DuplicatesTests` |
| REQ-001 AC-2 | Unit test | verified | `folded` |
| REQ-001 AC-3 | Unit test | verified | `clones`, with a real clone on APFS |
| REQ-002 AC-1 | Unit test | verified | `lastCopy` |
| REQ-002 AC-2 | Unit test | verified | `changed` and `drop` |

## Limits of the evidence

- The agent rendered the view offscreen with made-up files. Nobody has used it on real files.
- No test covers a file in iCloud. The code skips a file with the flag `SF_DATALESS`.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
