# Build report - 0000037-command-line

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 0 | 7 | 0 |
| P1 Plan | 0 | primary | 0 | 5 | 0 |
| P2 Implement | 0 | primary | 4 | 231 | 0 |
| P3 Validate and Accept | 0 | primary | 2 | 105 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- The first version never ended for a PDF, because SwiftUI needs a run loop. The agent changed the entry point and added a test that starts the real program.
- The Xcode project missed the new file, so the clean build failed. The agent moved the file into a synced folder.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
