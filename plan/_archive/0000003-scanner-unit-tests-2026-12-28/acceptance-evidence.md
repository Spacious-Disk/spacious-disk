# Acceptance Evidence - 0000003-scanner-unit-tests

**Decision:** accepted by the agent. Six criteria pass, and the CI criterion waits for the pull request run.

## Checks

- `swift test` passes 20 of 20 tests in a clean clone, with no warnings.
- `make-app.sh` exits 0.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 1. The docs reviewer found a ranking fault and a weak test.

## Security

No critical, high, or medium finding. One low finding stands: the missing sandbox.

## Execution

- The removal tests failed on the old `applyRemoval` and pass on the new one.
- The tests cover 94% of the lines in `DiskScanner.swift` and `FileNode.swift`.

## Open for the human

After a real removal in the app, check that the chart and the list update.

## Search

No program was missing.

## Docs edit pass

One cycle changed `docs/architecture.md` and ADR-0006. The final `prose-check.mjs` exit code was 0.
