# Build report - 0000012-reduce-motion

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 47 | 0 |
| P1 Plan | 0 | primary | 0 | 6 | 0 |
| P2 Implement | 0 | primary | 1 | 75 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 64 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- One test case removed its own animation, so it could not pass. The agent fixed the test.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
