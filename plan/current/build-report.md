# Build report - 0000011-menu-commands

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 33 | 0 |
| P1 Plan | 0 | primary | 0 | 6 | 0 |
| P2 Implement | 0 | primary | 6 | 366 | 0 |
| P3 Validate and Accept | 0 | primary | 1 | 34 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- None. One unit followed another.

## Self-corrections

- **Enclosing Folder** stayed grey after the user opened a folder. The live check found it, and the menu items became views.
- The test window never got the focus, because the Mac had a locked screen. The agent simulated the focus.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
