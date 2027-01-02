---
title: "Verification Report - 0000031-scan-search"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.29.0"
---
# Verification Report - 0000031-scan-search

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `text`, `wildcards`, `narrow`, and `path` in `ScanSearchTests` |
| REQ-001 AC-2 | Unit test and a rendered picture | verified | `expression`, and a picture of the message |
| REQ-001 AC-3 | Unit test and a rendered picture | verified | `limits`, and a picture of the note |
| REQ-002 AC-1 | Unit test | verified | `overlap` |
| REQ-002 AC-2 | Unit test | verified | `place` |

## Limits of the evidence

- The agent rendered the view offscreen. Nobody has typed in the field in the app.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
