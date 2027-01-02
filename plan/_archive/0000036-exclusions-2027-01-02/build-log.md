---
title: "Build Log - 0000036-exclusions"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000036-exclusions

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000036-exclusions` |
| Pipeline start | `2027-01-02T08:09:49Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:09:49Z` |
| End | `2027-01-02T08:09:57Z` |
| Wall clock | `0` |
| Wall clock (s) | `8` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2027-01-02T08:09:52Z)
- Track: light (one rule list in the scan options) (2027-01-02T08:09:52Z)
- Baseline: swift test passes 169 of 169 in CI on this tree (2027-01-02T08:09:52Z)
- Version: 0.34.0 (minor bump from 0.33.0) (2027-01-02T08:09:52Z)
- Backlog pickup: none for this feature (2027-01-02T08:09:53Z)
- P0 exchange (expected behaviour): Q: do the rules apply inside a bundle? / A: No. A bundle always has its full size (2027-01-02T08:09:53Z)
- P0 exchange (edge case): Q: does the app say that it left items out? / A: Yes, in a notice, and the item for unidentified space holds their size on a disk (2027-01-02T08:09:53Z)
- P0 exchange (acceptance check): Q: what proves it? / A: tests scan folders with each kind of rule (2027-01-02T08:09:54Z)
- P0 exchange (version bump): Q: which version? / A: 0.34.0 (2027-01-02T08:09:54Z)
- Design confirmed: agent (2027-01-02T08:09:55Z)
- Complete: P0 (2027-01-02T08:09:57Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:09:57Z` |
| End | `2027-01-02T08:10:03Z` |
| Wall clock | `0` |
| Wall clock (s) | `6` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2027-01-02T08:10:03Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:10:03Z` |
| End | `2027-01-02T08:11:49Z` |
| Wall clock | `1` |
| Wall clock (s) | `106` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U2 (docs, 2027-01-02T08:10:04Z)
- RED: U1 (2027-01-02T08:10:08Z)
- GREEN: U1 (2027-01-02T08:11:46Z)
- Done: U1 (code, inline, none, 2027-01-02T08:11:46Z)
- GREEN: U2 (docs, 2027-01-02T08:11:47Z)
- Done: U2 (docs, inline, none, 2027-01-02T08:11:47Z)
- Tests run: swift test, 173 of 173 pass (2027-01-02T08:11:47Z)
- Complete: P2 (2027-01-02T08:11:49Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:11:49Z` |
| End | `2027-01-02T08:12:45Z` |
| Wall clock | `0` |
| Wall clock (s) | `56` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Docs edit pass: 1 cycle, inline, 3 files changed, prose-check exit 0 (2027-01-02T08:12:41Z)
- Clean clone: swift test passes 173 of 173, and the bundle matches 15 of 15 facts (2027-01-02T08:12:45Z)
- Complete: P3 (2027-01-02T08:12:45Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:12:45Z` |
| End | `2027-01-02T08:25:47Z` |
| Wall clock | `13` |
| Wall clock (s) | `782` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 0 (none) (2027-01-02T08:12:47Z)
- Complete: P4 (2027-01-02T08:12:48Z)

- P4 closed: 2027-01-02T08:25:47Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `15` |
| Total wall clock (s) | `958` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |
- CI duration: 25s (run 53270707439, 2027-01-02T08:25:54Z)
- Merged: PR #40 (2027-01-02T08:25:47Z)
