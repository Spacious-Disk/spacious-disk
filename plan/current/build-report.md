# Build report - 0000009-hard-link-dedup

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 40 | 0 |
| P1 Plan | 0 | primary | 0 | 5 | 0 |
| P2 Implement | 0 | primary | 3 | 155 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 38 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- One test compared an optional `Int64` with an `Int`, so it failed on the right value.
- One requirement had six criteria. The agent split it in two. Avoidable: keep each requirement to three.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
