---
title: "Verification Report - 0000009-hard-link-dedup"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.9.0"
---
# Verification Report - 0000009-hard-link-dedup

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` | verified | Three names in two folders and a bundle give one size and 3 items |
| REQ-001 AC-2 | `swift test` | verified | 200 names give one entry |
| REQ-001 AC-3 | `swift test` | verified | Two equal files give both sizes |
| REQ-002 AC-1 | `swift test` | verified | Two scans by one scanner give the same total |
| REQ-002 AC-2 | `du` on a temporary folder | verified | Both give 3,076,096 bytes |
| REQ-002 AC-3 | Release harness, 21 runs of each version | verified | The median went from 0.213 s to 0.231 s, which is 8.6% slower |

## Limits of the evidence

- The timing ran with a warm file cache.
- Nobody has scanned a real backup or a package store.
- The scan still counts shared blocks of APFS clones more than once.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
