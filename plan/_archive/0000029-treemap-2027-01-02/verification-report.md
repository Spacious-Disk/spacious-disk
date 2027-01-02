---
title: "Verification Report - 0000029-treemap"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.27.0"
---
# Verification Report - 0000029-treemap

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `shares` and `squares` in `TreemapTests` |
| REQ-001 AC-2 | Unit test and a rendered picture | verified | `nested`, and a picture of a macOS folder with 913 areas |
| REQ-001 AC-3 | Unit test | verified | `nested` |
| REQ-002 AC-1 | Needs the app | not-verifiable | The app keeps the choice in `folderStyle`. A person must restart the app to see it |

## Limits of the evidence

- The agent rendered the treemap offscreen in both themes. Nobody has pointed at it or clicked it in the app.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
