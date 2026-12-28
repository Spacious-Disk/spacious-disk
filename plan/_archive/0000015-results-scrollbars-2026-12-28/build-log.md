---
title: "Build Log - 0000015-results-scrollbars"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000015-results-scrollbars

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000015-results-scrollbars` |
| Pipeline start | `2026-12-28T05:27:29Z` |
| Tool | `claude-code` |
| Primary model | `primary tier` |
| Cheaper model | `cheaper tier` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-28T05:27:29Z` |
| End | `2026-12-28T05:27:36Z` |
| Wall clock | `0` |
| Wall clock (s) | `7` |
| Model tier | primary |
| Skills loaded | ravintio-north-star, ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Adoption mode: standard-iterative (plan/_archive holds the earlier features) (2026-12-28T05:27:31Z)
- Track: light (one frame on the detail view and one fallback for the chart card) (2026-12-28T05:27:31Z)
- Baseline: swift test passes 63 of 63 in CI on this tree (2026-12-28T05:27:32Z)
- Version: 0.13.0 (minor bump from 0.12.0) (2026-12-28T05:27:32Z)
- Backlog pickup: 0000015-results-scrollbars (2026-12-28T05:27:32Z)
- P0 exchange (expected behaviour): Q: what does the user see after a scan that skipped folders? / A: the sidebar, the picker, the notice, the chart, and a list with its scrollbar (2026-12-28T05:27:33Z)
- P0 exchange (edge case): Q: what if the window is too short for the chart? / A: the chart card scrolls, and everything else stays in place (2026-12-28T05:27:33Z)
- P0 exchange (acceptance check): Q: what proves it? / A: a test places the real views in a small window and checks that each list stays inside it (2026-12-28T05:27:33Z)
- P0 exchange (version bump): Q: which version? / A: 0.13.0 (2026-12-28T05:27:33Z)
- Design confirmed: agent (2026-12-28T05:27:34Z)
- Complete: P0 (2026-12-28T05:27:36Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-28T05:27:36Z` |
| End | `2026-12-28T05:27:40Z` |
| Wall clock | `0` |
| Wall clock (s) | `4` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Complete: P1 (2026-12-28T05:27:40Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-28T05:27:40Z` |
| End | `2026-12-28T05:29:12Z` |
| Wall clock | `1` |
| Wall clock (s) | `92` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- RED: U1 (2026-12-28T05:27:46Z)
- GREEN: U1 (2026-12-28T05:29:04Z)
- Done: U1 (code, inline, none, 2026-12-28T05:29:04Z)
- RED: U2 (docs, 2026-12-28T05:29:05Z)
- GREEN: U2 (docs, 2026-12-28T05:29:09Z)
- Done: U2 (docs, inline, none, 2026-12-28T05:29:09Z)
- Tests run: REQ-001: 2 new tests fail on the old code and pass on the new code (2026-12-28T05:29:09Z)
- Tests run: REQ-002: the real window at two sizes, with and without skipped folders (2026-12-28T05:29:10Z)
- Tests run: full suite: 65 passed, 0 failed (2026-12-28T05:29:10Z)
- Complete: P2 (2026-12-28T05:29:12Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-28T05:29:12Z` |
| End | `2026-12-28T05:30:00Z` |
| Wall clock | `0` |
| Wall clock (s) | `48` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Docs edit pass: 1 cycle, inline, 0 files changed, prose-check exit 0 (2026-12-28T05:29:56Z)
- Clean clone: swift test passes 65 of 65, and the bundle matches 15 of 15 facts (2026-12-28T05:30:00Z)
- Complete: P3 (2026-12-28T05:30:00Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-28T05:30:00Z` |
| End | `2026-12-28T05:40:53Z` |
| Wall clock | `10` |
| Wall clock (s) | `653` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator (light run) |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | `none` |
- Self-corrections: 1 (a test that passed on the faulty code) (2026-12-28T05:30:02Z)
- Complete: P4 (2026-12-28T05:30:02Z)

- P4 closed: 2026-12-28T05:40:53Z
---

## Summary

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `13` |
| Total wall clock (s) | `804` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `1` |
| Phases skipped | `none` |
- CI duration: 32s (run 52233105816, 2026-12-28T05:41:37Z)
- Merged: PR #14 (2026-12-28T05:40:53Z)
