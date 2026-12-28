# Build report - 0000004-verification-checklist

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 83 | 0 |
| P1 Plan | 0 | primary | 0 | 9 | 0 |
| P2 Implement | 0 | primary | 2 | 134 | 0 |
| P3 Validate and Accept | 1 | primary | 1 | 111 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

# Build report - 0000004-verification-checklist

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 83 | 0 |
| P1 Plan | 0 | primary | 0 | 9 | 0 |
| P2 Implement | 0 | primary | 2 | 134 | 0 |
| P3 Validate and Accept | 1 | primary | 2 | 111 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The agent opened P2 late and moved its start to the first RED marker.
- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- One subagent edited the docs and reviewed the code while the clean clone ran.

## Self-corrections

- The agent opened P2 late. Avoidable: open each phase before its first unit.
- One log line used the passive voice, so the script refused it.
- A cancelled scan could show old counts for a moment. The reviewer found it.

## Suggestions

- P2: check the open phase before the first RED marker.

## Stops

- None in this run.

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | not measured | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 1 |
| docs | inline | 1 | 0 |
| test | inline | 1 | 0 |
