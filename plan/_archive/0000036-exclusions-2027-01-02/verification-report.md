---
title: "Verification Report - 0000036-exclusions"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.34.0"
---
# Verification Report - 0000036-exclusions

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Unit test | verified | `names` in `ExclusionsTests` |
| REQ-001 AC-2 | Unit test | verified | `path` |
| REQ-001 AC-3 | Unit test | verified | `notice`, with a saved scan |

## Limits of the evidence

- The agent rendered the settings offscreen. Nobody has added a rule in the app.
- A rule that changes between two scans looks like a new or removed folder in the Changes view.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
