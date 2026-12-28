# Build report - 0000015-results-scrollbars

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 7 | 0 |
| P1 Plan | 0 | primary | 0 | 4 | 0 |
| P2 Implement | 0 | primary | 2 | 92 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 48 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- The first list test passed on the faulty code, because it left out the split view. The agent added the split view, and the test then failed as it should.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
