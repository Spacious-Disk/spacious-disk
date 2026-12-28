---
title: "Verification Report - 0000004-verification-checklist"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.4.0"
---
# Verification Report - 0000004-verification-checklist

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` | verified | 5 lifecycle tests pass. The stop tests cancel right after the start. |
| REQ-001 AC-2 | `swift test` | verified | 2 navigation tests pass |
| REQ-001 AC-3 | `swift test` | verified | 2 removal tests pass, and no file reached the real Trash |
| REQ-002 AC-1 | Release harness on a temporary folder | verified | 100,000 files took 0.19 to 0.22 s in three runs, with a 122 MB peak |
| REQ-003 AC-1 | `open` and `lsappinfo` | verified | macOS listed a foreground app with one 1180 by 760 window |
| REQ-003 AC-2 | Read of `HANDOFF.md` section 8 | verified | 8 checks read as passed and 11 as open for a person |

## Limits of the evidence

- No test stops a scan halfway, and no test covers the fix for old counts.
- The large scan ran with a warm file cache. A first scan of a real disk takes longer.

## Open for the human

`HANDOFF.md` section 8 lists the 11 open checks.
