---
title: "Build Log - 0000003-scanner-unit-tests"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000003-scanner-unit-tests

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000003-scanner-unit-tests` |
| Pipeline start | `2026-12-28T01:31:50Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-28T01:31:50Z` |
| End | `2026-12-28T01:32:56Z` |
| Wall clock | `1` |
| Wall clock (s) | `66` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Blocked: north-star conflict: the squash commit bb21a35 of PR 2 had a personal author address (2026-12-28T01:32:14Z)
- Resolved: north-star conflict: the human approved a second rewrite, and 8b66177 replaced bb21a35 on main with the same tree (2026-12-28T01:32:15Z)
- P0 finding: the gh token lacks the user:email scope, so the agent holds the next merge until it can read the setting (2026-12-28T01:32:15Z)
- Adoption mode: standard-iterative (plan/_archive holds two features) (2026-12-28T01:32:15Z)
- Track: light (unit tests, one CI job, and a small fix to applyRemoval) (2026-12-28T01:32:16Z)
- Baseline: the clean-clone build passed on this tree in P3 of 0000002, and no unit suite exists yet (2026-12-28T01:32:16Z)
- Version: 0.3.0 (minor bump from 0.2.0) (2026-12-28T01:32:16Z)
- Backlog pickup: 0000014-removal-counts pulled in. 0000013-trash-shortcut stays for 0000004 (2026-12-28T01:32:16Z)
- P0 exchange (expected behaviour): Q: what must the tests cover? / A: DiskScanner and FileNode.applyRemoval on temporary folders, from north star step 3 (2026-12-28T01:32:17Z)
- P0 exchange (aggregate): Q: how does a removal change a folder that hides the item? / A: it lowers the aggregate entry of the deepest folder, because that entry holds the item (2026-12-28T01:32:17Z)
- P0 exchange (acceptance check): Q: what proves it? / A: swift test passes in a clean clone and in a macOS CI job (2026-12-28T01:32:17Z)
- P0 exchange (version bump): Q: which version? / A: 0.3.0 (2026-12-28T01:32:17Z)
- Design confirmed: agent (2026-12-28T01:32:18Z)
- Complete: P0 (2026-12-28T01:32:56Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-28T01:32:56Z` |
| End | `2026-12-28T01:33:30Z` |
| Wall clock | `0` |
| Wall clock (s) | `34` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2026-12-28T01:33:30Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-28T01:33:30Z` |
| End | `2026-12-28T01:35:49Z` |
| Wall clock | `2` |
| Wall clock (s) | `139` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U1 (2026-12-28T01:33:33Z)
- GREEN: U1 (2026-12-28T01:34:07Z)
- Done: U1 (test, inline, none, 2026-12-28T01:34:07Z)
- RED: U2 (2026-12-28T01:34:12Z)
- RED evidence: the removal tests first ran against the old applyRemoval, after a compile fix in the test file (2026-12-28T01:34:26Z)
- GREEN: U2 (2026-12-28T01:35:19Z)
- Done: U2 (code, inline, none, 2026-12-28T01:35:20Z)
- Rework: REQ-002 (U2): the first fix rejected each path, because a temporary root and its children use different forms of the same path (2026-12-28T01:35:20Z)
- RED: U3 (config, 2026-12-28T01:35:21Z)
- RED: U4 (docs, 2026-12-28T01:35:22Z)
- GREEN: U3 (config, 2026-12-28T01:35:46Z)
- Done: U3 (config, inline, none, 2026-12-28T01:35:46Z)
- GREEN: U4 (docs, 2026-12-28T01:35:47Z)
- Done: U4 (docs, inline, none, 2026-12-28T01:35:47Z)
- Marker note: U3 has no local check. The pull request run is its first proof (2026-12-28T01:35:47Z)
- Tests run: REQ-001: 11 scanner tests passed (2026-12-28T01:35:47Z)
- Tests run: REQ-002: 8 removal tests passed (2026-12-28T01:35:48Z)
- Tests run: full suite: 19 passed, 0 failed (2026-12-28T01:35:48Z)
- Complete: P2 (2026-12-28T01:35:49Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-28T01:35:49Z` |
| End | `2026-12-28T01:38:24Z` |
| Wall clock | `2` |
| Wall clock (s) | `155` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U5 (2026-12-28T01:37:29Z)
- GREEN: U5 (2026-12-28T01:37:32Z)
- Done: U5 (code, inline, none, 2026-12-28T01:37:33Z)
- Rework: REQ-002 (U5): the docs reviewer found that a shrunken folder kept its rank, and that one test never reached its folder (2026-12-28T01:37:33Z)
- Docs edit pass: 1 cycle, 2 files changed, prose-check exit 0 (2026-12-28T01:38:00Z)
- Clean clone: swift test passes 20 of 20, and make-app.sh exits 0 with no warnings (2026-12-28T01:38:21Z)
- Baseline check: no unit suite existed before, so no new failure exists (2026-12-28T01:38:21Z)
- Complete: P3 (2026-12-28T01:38:24Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-28T01:38:24Z` |
| End | `2026-12-28T02:19:28Z` |
| Wall clock | `41` |
| Wall clock (s) | `2464` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 3 (a test compile error, a path check that was too strict, and the ranking fault) (2026-12-28T01:38:25Z)
- Complete: P4 (2026-12-28T01:38:25Z)

- P4 closed: 2026-12-28T02:19:28Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `47` |
| Total wall clock (s) | `2858` |
| Total agents spawned | `1` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `1` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `3` |
| Phases skipped | `none` |
- CI duration: 29s (run 52203704495, 2026-12-28T02:19:54Z)
- Merged: PR #3 (2026-12-28T02:19:28Z)
