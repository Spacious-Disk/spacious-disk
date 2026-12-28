# Acceptance Evidence - 0000007-chart-hover-selection

**Decision:** accepted by the agent. All 5 criteria pass.

## Checks

- `swift test` passes 38 of 38 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 1. The reviewer found that a row outside the top eight never lit up.

## Security

No critical, high, or medium finding. One low finding stands.

## Execution

- The agent rendered the chart offscreen and compared 347 points with the angle maths.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One cycle changed `HANDOFF.md` and ADR-0010. The final `prose-check.mjs` exit code was 0.
