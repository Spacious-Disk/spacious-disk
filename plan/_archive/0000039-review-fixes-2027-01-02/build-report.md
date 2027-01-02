# Build report - 0000039-review-fixes

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 8 | 0 |
| P1 Plan | 0 | primary | 0 | 6 | 0 |
| P2 Implement | 0 | primary | 4 | 272 | 0 |
| P3 Validate and Accept | 0 | primary | 0 | 56 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

# Build report - 0000039-review-fixes

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 8 | 0 |
| P1 Plan | 0 | primary | 0 | 6 | 0 |
| P2 Implement | 0 | primary | 5 | 272 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 56 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- The first test for the closed row sent its command the wrong way. The agent changed the test to read the selection.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | not measured | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 1 | 0 |
