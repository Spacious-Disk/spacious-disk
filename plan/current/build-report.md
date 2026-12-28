# Build report - 0000003-scanner-unit-tests

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 1 | 66 | 0 |
| P1 Plan | 0 | primary | 1 | 34 | 0 |
| P2 Implement | 0 | primary | 2 | 139 | 0 |
| P3 Validate and Accept | 1 | primary | 3 | 155 | 0 |
| P4 Ship | 0 | primary | 0 | 1 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- One subagent edited the docs and reviewed the code.
- The units ran in sequence, because each one used the test target.

## Self-corrections

- A test file did not compile, because the compiler could not infer a list type.
- The first fix checked the path against the root, which uses another form of the same path.
- A shrunken folder kept its rank. The reviewer found it.

## Suggestions

- P3: ask the docs reviewer for code concerns too. It found two faults here.

## Stops

- Blocked: the squash commit of PR 2 published a personal address. The human approved a second rewrite of `main`.

Inherited failures: none
