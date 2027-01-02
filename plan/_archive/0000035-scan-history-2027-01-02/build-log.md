---
title: "Build Log - 0000035-scan-history"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000035-scan-history

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000035-scan-history` |
| Pipeline start | `2027-01-02T07:59:33Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:59:33Z` |
| End | `2027-01-02T07:59:40Z` |
| Wall clock | `0` |
| Wall clock (s) | `7` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2027-01-02T07:59:35Z)
- Track: light (one more folder in the store and one view) (2027-01-02T07:59:35Z)
- Baseline: swift test passes 164 of 164 in CI on this tree (2027-01-02T07:59:36Z)
- Version: 0.33.0 (minor bump from 0.32.0) (2027-01-02T07:59:36Z)
- Backlog pickup: none for this feature (2027-01-02T07:59:36Z)
- P0 exchange (expected behaviour): Q: how many scans does the app keep? / A: Up to 10 for each location, spread over time (2027-01-02T07:59:36Z)
- P0 exchange (edge case): Q: how does the app drop an old one without a deletion? / A: A new scan takes over the file of a scan that has close neighbours (2027-01-02T07:59:37Z)
- P0 exchange (acceptance check): Q: what proves it? / A: tests fill the history, compare two trees, and restart the model (2027-01-02T07:59:37Z)
- P0 exchange (version bump): Q: which version? / A: 0.33.0 (2027-01-02T07:59:37Z)
- Design confirmed: agent (2027-01-02T07:59:38Z)
- Complete: P0 (2027-01-02T07:59:40Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:59:40Z` |
| End | `2027-01-02T07:59:45Z` |
| Wall clock | `0` |
| Wall clock (s) | `5` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2027-01-02T07:59:45Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2027-01-02T07:59:45Z` |
| End | `2027-01-02T08:02:18Z` |
| Wall clock | `2` |
| Wall clock (s) | `153` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U2 (docs, 2027-01-02T07:59:47Z)
- RED: U1 (2027-01-02T07:59:51Z)
- GREEN: U1 (2027-01-02T08:02:14Z)
- Done: U1 (code, inline, none, 2027-01-02T08:02:15Z)
- GREEN: U2 (docs, 2027-01-02T08:02:15Z)
- Done: U2 (docs, inline, none, 2027-01-02T08:02:15Z)
- Tests run: swift test, 169 of 169 pass (2027-01-02T08:02:15Z)
- Complete: P2 (2027-01-02T08:02:18Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:02:18Z` |
| End | `2027-01-02T08:03:11Z` |
| Wall clock | `0` |
| Wall clock (s) | `53` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Docs edit pass: 1 cycle, inline, 3 files changed, prose-check exit 0 (2027-01-02T08:03:07Z)
- Clean clone: swift test passes 169 of 169, and the bundle matches 15 of 15 facts (2027-01-02T08:03:11Z)
- Complete: P3 (2027-01-02T08:03:11Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2027-01-02T08:03:11Z` |
| End | `2027-01-02T08:08:35Z` |
| Wall clock | `5` |
| Wall clock (s) | `324` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 0 (none) (2027-01-02T08:03:14Z)
- Complete: P4 (2027-01-02T08:03:14Z)

- P4 closed: 2027-01-02T08:08:35Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `9` |
| Total wall clock (s) | `542` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |
- CI duration: 44s (run 53269737651, 2027-01-02T08:09:48Z)
- Merged: PR #39 (2027-01-02T08:08:35Z)
