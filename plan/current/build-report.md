# Build report - 0000030-statistics

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 15 | 0 |
| P1 Plan | 0 | primary | 0 | 19 | 0 |
| P2 Implement | 0 | primary | 5 | 296 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 48 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- The first version of the view overlapped its labels and hid the table in a short window. The agent changed the layout after a rendered picture and a failed layout test.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
