---
title: "Verification Report - 0000003-scanner-unit-tests"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.3.0"
---
# Verification Report - 0000003-scanner-unit-tests

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` | verified | 5 ranking and total tests pass on temporary folders |
| REQ-001 AC-2 | `swift test` | verified | 4 option tests pass, 2 of them with the option on and off |
| REQ-001 AC-3 | `swift test` | verified | The link is absent, and the locked folder has size 0 |
| REQ-002 AC-1 | `swift test` | verified | 5 tests pass, and 4 of them failed on the old code |
| REQ-002 AC-2 | `swift test` | verified | 2 tests pass, and both failed on the old code |
| REQ-002 AC-3 | `swift test` | verified | 2 tests pass, one with four unknown paths |
| REQ-003 AC-1 | The pull request run | not-verifiable | The macOS job runs once the pull request exists. Its result decides the merge. |

The suite takes under 1 s, against a target of 10 s. The tests cover 94% of the lines in `DiskScanner.swift` and `FileNode.swift`.

## Open for the human

After a real removal in the app, check that the chart and the list update. The other open checks from 0000001-build-and-run stay open.
