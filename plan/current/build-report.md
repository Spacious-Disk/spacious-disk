# Build report - 0000007-chart-hover-selection

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 65 | 0 |
| P1 Plan | 0 | primary | 0 | 5 | 0 |
| P2 Implement | 0 | primary | 1 | 74 | 0 |
| P3 Validate and Accept | 1 | primary | 2 | 144 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- One subagent edited the docs and reviewed the code.

## Self-corrections

- Rows outside the top eight never lit up. The reviewer found it.
- The pixel check read colours for the wrong theme. The agent fixed the check.
- Two docs breaches stopped a commit. Avoidable: run the docs checks before the commit.

## Suggestions

- None.

## Stops

- None in this run.

Inherited failures: none
