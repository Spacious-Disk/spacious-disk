---
title: "Verification Report - 0000034-exports"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.32.0"
---
# Verification Report - 0000034-exports

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test and a real file | verified | `csv` in `ReportTests` parses the file again |
| REQ-001 AC-2 | Unit test and a rendered page | verified | `html` |
| REQ-001 AC-3 | Unit test and a rendered page | verified | `pdf` counts the pages and reads their text |
| REQ-002 AC-1 | Unit test | verified | `limits` |

## Limits of the evidence

- The agent wrote the files from a test. Nobody has used the sheet or the save panel in the app.
- Nobody has opened the CSV in Excel or Numbers.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
