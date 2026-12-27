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
