---
title: "Build Log - 0000017-root-alias"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000017-root-alias

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000017-root-alias` |
| Pipeline start | `2027-01-01T10:19:10Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2027-01-01T10:19:10Z` |
| End | `2027-01-01T10:19:18Z` |
| Wall clock | `0` |
| Wall clock (s) | `8` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2027-01-01T10:19:13Z)
- Track: light (one check in the scanner) (2027-01-01T10:19:13Z)
- Baseline: swift test passes 73 of 73 in CI on this tree (2027-01-01T10:19:13Z)
- Version: 0.15.0 (minor bump from 0.14.0) (2027-01-01T10:19:13Z)
- Backlog pickup: none for this feature (2027-01-01T10:19:14Z)
- P0 exchange (expected behaviour): Q: what total does a scan of Macintosh HD show? / A: Used, with each file counted once (2027-01-01T10:19:14Z)
- P0 exchange (edge case): Q: what if the user scans / through Scan Folder? / A: The same check applies, because it compares each folder with the top folder of the scan (2027-01-01T10:19:14Z)
- P0 exchange (acceptance check): Q: what proves it? / A: a test compares the second name of the disk with its top folder, and a real scan of Macintosh HD matches Used (2027-01-01T10:19:15Z)
- P0 exchange (version bump): Q: which version? / A: 0.15.0 (2027-01-01T10:19:15Z)
- Design confirmed: agent (2027-01-01T10:19:16Z)
- Complete: P0 (2027-01-01T10:19:18Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2027-01-01T10:19:18Z` |
| End | `2027-01-01T10:19:23Z` |
| Wall clock | `0` |
| Wall clock (s) | `5` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2027-01-01T10:19:23Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2027-01-01T10:19:23Z` |
| End | `2027-01-01T10:22:51Z` |
| Wall clock | `3` |
| Wall clock (s) | `208` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Tests run: swift test, 76 of 76 pass (2027-01-01T10:22:49Z)
- Complete: P2 (2027-01-01T10:22:51Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2027-01-01T10:22:51Z` |
| End | `2027-01-01T10:24:20Z` |
| Wall clock | `1` |
| Wall clock (s) | `89` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U1 (2027-01-01T10:24:08Z)
- GREEN: U1 (2027-01-01T10:24:12Z)
- Done: U1 (code, inline, none, 2027-01-01T10:24:12Z)
- RED: U2 (docs, 2027-01-01T10:24:12Z)
- GREEN: U2 (docs, 2027-01-01T10:24:14Z)
- Done: U2 (docs, inline, none, 2027-01-01T10:24:14Z)
- Note: P2 logged GREEN marks for U1 and U2 with no RED marks. The agent removed them, ran the failing and passing tests again in P3, and marked both units here (2027-01-01T10:24:14Z)
- Docs edit pass: 1 cycle, inline, 2 files changed, prose-check exit 0 (2027-01-01T10:24:14Z)
- Clean clone: swift test passes 76 of 76, and the bundle matches 15 of 15 facts (2027-01-01T10:24:20Z)
- Complete: P3 (2027-01-01T10:24:20Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2027-01-01T10:24:20Z` |
| End | `2027-01-01T10:27:28Z` |
| Wall clock | `3` |
| Wall clock (s) | `188` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 2 (a check by name that missed the path, and missing test marks) (2027-01-01T10:24:22Z)
- Complete: P4 (2027-01-01T10:24:22Z)

- P4 closed: 2027-01-01T10:27:28Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `8` |
| Total wall clock (s) | `498` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `2` |
| Phases skipped | `none` |
- CI duration: 30s (run 53125325374, 2027-01-01T10:27:50Z)
- Merged: PR #17 (2027-01-01T10:27:28Z)
