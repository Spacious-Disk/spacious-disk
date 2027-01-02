# Acceptance Evidence - 0000035-scan-history

**Decision:** accepted by the agent. All 4 criteria pass.

## Checks

- `swift test` passes 169 of 169 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No open critical or high finding. The security report lists each medium one with its mitigation. The change adds no dependency.

## Execution

- The agent compared two scans of a macOS system folder in 25 ms.
- The agent rendered the view with six scans over four months.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

The pass read `README.md`, `HANDOFF.md`, and `docs/architecture.md` in 1 cycle. The final `prose-check.mjs` exit code was 0.
