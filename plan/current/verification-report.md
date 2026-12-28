---
title: "Verification Report - 0000010-smart-suggestions"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.10.0"
---
# Verification Report - 0000010-smart-suggestions

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` on made-up trees | verified | Five items land in five groups, biggest first |
| REQ-001 AC-2 | `swift test` | verified | Small items, new downloads, live projects, and installed tools stay out |
| REQ-001 AC-3 | `swift test` | verified | Scans of a disk, a home folder, and single folders give the right groups |
| REQ-002 AC-1 | `swift test` | verified | A removal drops the item and the total. The test replaces the Trash. |
| REQ-002 AC-2 | Read of the source | verified | The selection starts empty, and nothing sets it on a new scan |
| REQ-002 AC-3 | None | not-verifiable | The permission check refused the script that renders the view |

## Limits of the evidence

- Nobody has seen the view.
- The agent did not time the search. The scan itself is 1.4% slower at the median.
- The rules rest on known folder names, and an app can keep work in its cache.
- If the scan leaves out hidden files, it can miss a recent change in a download.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the view.
