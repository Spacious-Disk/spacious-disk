---
title: "Build Log - 0000029-treemap"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000029-treemap

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000029-treemap` |
| Pipeline start | `2027-01-02T07:07:25Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:07:25Z` |
| End | `2027-01-02T07:08:51Z` |
| Wall clock | `1` |
| Wall clock (s) | `86` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2027-01-02T07:08:46Z)
- Track: light (one layout type and one view) (2027-01-02T07:08:46Z)
- Baseline: swift test passes 127 of 127 in CI on this tree (2027-01-02T07:08:46Z)
- Version: 0.27.0 (minor bump from 0.26.0) (2027-01-02T07:08:47Z)
- Backlog pickup: none for this feature (2027-01-02T07:08:47Z)
- P0 exchange (expected behaviour): Q: what does the treemap show? / A: Nested areas for the open folder, each as large as its share of the space (2027-01-02T07:08:47Z)
- P0 exchange (edge case): Q: what about items too small to draw? / A: They leave a gap, and the list still shows them (2027-01-02T07:08:47Z)
- P0 exchange (acceptance check): Q: what proves it? / A: tests compare each area with the size of its item, and a picture shows the view (2027-01-02T07:08:48Z)
- P0 exchange (version bump): Q: which version? / A: 0.27.0 (2027-01-02T07:08:48Z)
- Design confirmed: agent (2027-01-02T07:08:49Z)
- Complete: P0 (2027-01-02T07:08:51Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:08:51Z` |
| End | `2027-01-02T07:08:57Z` |
| Wall clock | `0` |
| Wall clock (s) | `6` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2027-01-02T07:08:57Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:08:57Z` |
| End | `2027-01-02T07:10:35Z` |
| Wall clock | `1` |
| Wall clock (s) | `98` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U1 (2027-01-02T07:09:02Z)
- RED: U2 (docs, 2027-01-02T07:09:02Z)
- GREEN: U1 (2027-01-02T07:10:32Z)
- Done: U1 (code, inline, none, 2027-01-02T07:10:32Z)
- GREEN: U2 (docs, 2027-01-02T07:10:32Z)
- Done: U2 (docs, inline, none, 2027-01-02T07:10:33Z)
- Tests run: swift test, 131 of 131 pass (2027-01-02T07:10:33Z)
- Complete: P2 (2027-01-02T07:10:35Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:10:35Z` |
| End | `2027-01-02T07:11:24Z` |
| Wall clock | `0` |
| Wall clock (s) | `49` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Docs edit pass: 1 cycle, inline, 3 files changed, prose-check exit 0 (2027-01-02T07:11:20Z)
- Clean clone: swift test passes 131 of 131, and the bundle matches 15 of 15 facts (2027-01-02T07:11:24Z)
- Complete: P3 (2027-01-02T07:11:24Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:11:24Z` |
| End | `2027-01-02T07:15:58Z` |
| Wall clock | `4` |
| Wall clock (s) | `274` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 0 (none) (2027-01-02T07:11:27Z)
- Complete: P4 (2027-01-02T07:11:27Z)

- P4 closed: 2027-01-02T07:15:58Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `8` |
| Total wall clock (s) | `513` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |
- CI duration: 23s (run 53264582040, 2027-01-02T07:16:05Z)
- Merged: PR #33 (2027-01-02T07:15:58Z)
