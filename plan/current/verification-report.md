---
title: "Verification Report - 0000035-scan-history"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.33.0"
---
# Verification Report - 0000035-scan-history

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `limit` in `HistoryTests` writes 20 scans and reads 10 |
| REQ-001 AC-2 | Unit test | verified | `restart`, with real scans of a temporary folder |
| REQ-002 AC-1 | Unit test and a rendered picture | verified | `compare` |
| REQ-002 AC-2 | Unit test and a rendered picture | verified | `compare` and `folded` |

## Limits of the evidence

- The agent rendered the view with made-up files and dates. Nobody has compared real scans in the app.
- A comparison shows no change under 10 MB.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
