---
title: "Verification Report - 0000037-command-line"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.35.0"
---
# Verification Report - 0000037-command-line

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test and a run of the program | verified | `output` and `program` in `CommandLineTests`, and a PDF of a macOS system folder |
| REQ-001 AC-2 | Unit test | verified | `output` |
| REQ-001 AC-3 | Unit test and a run of the program | verified | `usage` and `missing` |

## Limits of the evidence

- The agent checked the launchd file with `plutil` and installed no schedule on this Mac.
- Nobody has run the command from the app bundle in the Applications folder.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
