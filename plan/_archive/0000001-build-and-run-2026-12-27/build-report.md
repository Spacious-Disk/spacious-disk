# Build report - 0000001-build-and-run

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) | Wall clock (s) | Parallel batches |
|-------|--------|------------|------------------|----------------|------------------|
| P0 Discovery | 0 | primary | 27 | 1673 | 0 |
| P1 Plan | 0 | primary | 0 | 53 | 0 |
| P2 Implement | 0 | primary | 2 | 164 | 0 |
| P3 Validate and Accept | 1 | primary | 2 | 130 | 0 |
| P4 Ship | 0 | primary | 0 | 17 | 0 |

- The P4 time is provisional. `post-squash.mjs` closes it at the PR's close time.

## Parallelism

- P3 ran the clean-clone build and the pack suite at the same time.
- P3 sent the docs edit pass to one subagent. The agent wrote the reports while it ran.
- P1 and P2 ran in sequence, because each unit used the result of the one before.

## Self-corrections

- The write hook refused `product.yml` before the design. Avoidable: the hook names its order.
- The write hook could not read `LICENSE` in the design. Avoidable with the `./LICENSE` form.
- The first doc manifests had the wrong file names. Avoidable: the hook names the right form.

## Suggestions

- P2: add a Swift CI job with the first unit tests, so CI catches a build failure.

## Stops

- Blocked: the push failed, because no remote existed. The human approved the repository.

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
| code | inline | 2 | 0 |
| docs | inline | 2 | 0 |
| docs | primary | 1 | 0 |
