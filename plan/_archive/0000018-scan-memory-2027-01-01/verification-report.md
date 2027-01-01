---
title: "Verification Report - 0000018-scan-memory"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.16.0"
---
# Verification Report - 0000018-scan-memory

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test`, which scans 16,000 files in a temporary folder | verified | Each file takes up fewer than 700 bytes. The same test fails on the old code. |
| REQ-001 AC-2 | `swift test` | verified | Names with spaces, accents, `%`, `#`, and `:` all lead to their files |
| REQ-001 AC-3 | A command-line program with the app's scanner | verified | Home peaks at 425 MB instead of 1,653 MB. Macintosh HD peaks at 734 MB instead of 4,596 MB. |

## Limits of the evidence

- The program measures the scanner alone. The window and the chart add memory of their own.
- Nobody has measured the app itself after this change.
- The old and new scans of Macintosh HD took between 117 s and 139 s. The runs are too few to rank them.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
