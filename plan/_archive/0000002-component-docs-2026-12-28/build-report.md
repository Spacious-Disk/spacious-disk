# Build report - 0000002-component-docs

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 376 | 22611 | 0 |
| P1 Plan | 0 | primary | 1 | 65 | 0 |
| P2 Implement | 0 | primary | 1 | 79 | 0 |
| P3 Validate and Accept | 1 | primary | 1 | 106 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

# Build report - 0000002-component-docs

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 376 | 22611 | 0 |
| P1 Plan | 0 | primary | 1 | 65 | 0 |
| P2 Implement | 0 | primary | 1 | 79 | 0 |
| P3 Validate and Accept | 1 | primary | 1 | 106 | 0 |
| P4 Ship | 0 | primary | 0 | 2 | 0 |

- The P0 time includes about six hours of waiting for the human's answer to the address stop.
- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- P3 sent the docs edit pass to one subagent. The agent wrote the reports while it ran.
- P1 and P2 ran in sequence, because the docs cite the manifest.

## Self-corrections

- Two sentences broke the length limit, in the design and in the build log. Avoidable: the prose check names the limit.
- The agent logged the U2 RED marker after it wrote the page. Avoidable: log the marker before the change.

## Suggestions

- P4: check the author address of each squash commit right after the merge.

## Stops

- Blocked: a squash commit published a personal address. The human approved a rewrite of `main`.

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 1 | 1 | ok |
| Mid-pipeline design changes | 1 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | not measured | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| docs | primary | 1 | 0 |
