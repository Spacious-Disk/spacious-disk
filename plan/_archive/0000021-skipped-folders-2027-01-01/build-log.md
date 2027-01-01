---
title: "Build Log - 0000021-skipped-folders"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000021-skipped-folders

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000021-skipped-folders` |
| Pipeline start | `2027-01-01T21:42:03Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2027-01-01T21:42:03Z` |
| End | `2027-01-01T21:42:10Z` |
| Wall clock | `0` |
| Wall clock (s) | `7` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2027-01-01T21:42:05Z)
- Track: light (one more detail on a notice that exists) (2027-01-01T21:42:05Z)
- Baseline: swift test passes 86 of 86 in CI on this tree (2027-01-01T21:42:06Z)
- Version: 0.19.0 (minor bump from 0.18.0) (2027-01-01T21:42:06Z)
- Backlog pickup: none for this feature (2027-01-01T21:42:06Z)
- P0 exchange (expected behaviour): Q: what does the user see? / A: A button on the notice opens a list of the folders, in two groups (2027-01-01T21:42:06Z)
- P0 exchange (edge case): Q: what if a scan skips a huge number of folders? / A: The app counts them all and lists the first 5,000 (2027-01-01T21:42:07Z)
- P0 exchange (acceptance check): Q: what proves it? / A: tests lock folders in a temporary folder and check their paths and their group (2027-01-01T21:42:07Z)
- P0 exchange (version bump): Q: which version? / A: 0.19.0 (2027-01-01T21:42:07Z)
- Design confirmed: agent (2027-01-01T21:42:08Z)
- Complete: P0 (2027-01-01T21:42:10Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2027-01-01T21:42:10Z` |
| End | `2027-01-01T21:42:16Z` |
| Wall clock | `0` |
| Wall clock (s) | `6` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2027-01-01T21:42:16Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2027-01-01T21:42:16Z` |
| End | `2027-01-01T21:43:13Z` |
| Wall clock | `0` |
| Wall clock (s) | `57` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U1 (2027-01-01T21:42:46Z)
- RED: U2 (docs, 2027-01-01T21:42:46Z)
- GREEN: U1 (2027-01-01T21:43:10Z)
- Done: U1 (code, inline, none, 2027-01-01T21:43:10Z)
- GREEN: U2 (docs, 2027-01-01T21:43:11Z)
- Done: U2 (docs, inline, none, 2027-01-01T21:43:11Z)
- Tests run: swift test, 89 of 89 pass (2027-01-01T21:43:11Z)
- Complete: P2 (2027-01-01T21:43:13Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2027-01-01T21:43:13Z` |
| End | `2027-01-01T21:43:58Z` |
| Wall clock | `0` |
| Wall clock (s) | `45` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Docs edit pass: 1 cycle, inline, 3 files changed, prose-check exit 0 (2027-01-01T21:43:54Z)
- Clean clone: swift test passes 89 of 89, and the bundle matches 15 of 15 facts (2027-01-01T21:43:58Z)
- Complete: P3 (2027-01-01T21:43:58Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2027-01-01T21:43:58Z` |
| End | `2027-01-01T21:47:37Z` |
| Wall clock | `3` |
| Wall clock (s) | `219` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 0 (none) (2027-01-01T21:44:00Z)
- Complete: P4 (2027-01-01T21:44:01Z)

- P4 closed: 2027-01-01T21:47:37Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `5` |
| Total wall clock (s) | `334` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |
- CI duration: 25s (run 53204203120, 2027-01-01T21:47:44Z)
- Merged: PR #24 (2027-01-01T21:47:37Z)
