# Build report - 0000016-disk-total

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 8 | 0 |
| P1 Plan | 0 | primary | 0 | 5 | 0 |
| P2 Implement | 0 | primary | 3 | 165 | 0 |
| P3 Validate and Accept | 1 | primary | 6 | 349 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- One subagent edited the docs and reviewed the code.

## Self-corrections

- A disk that went away left stale figures. The app now keeps the last ones.
- The Trash prompt promised free space at once. It now says that the user must empty the Trash.
- A test used the path before macOS resolved it. The agent changed the test.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
