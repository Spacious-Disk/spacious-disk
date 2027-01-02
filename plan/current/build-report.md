# Build report - 0000033-details-tree

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 8 | 0 |
| P1 Plan | 0 | primary | 0 | 5 | 0 |
| P2 Implement | 0 | primary | 1 | 78 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 57 | 0 |
| P4 Ship | 0 | primary | 0 | 3 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- A test let its tree go too early, so a row lost its parent. The agent kept the tree alive in the test.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
