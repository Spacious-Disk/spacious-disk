# Acceptance Evidence - 0000025-external-disks

**Decision:** accepted by the agent. All 3 criteria pass.

## Checks

- `swift test` passes 111 of 111 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. The change adds no dependency.

## Execution

- `Disks.external()` found a mounted test image and its size.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

The pass read `README.md`, `HANDOFF.md`, and `docs/architecture.md` in 1 cycle. The final `prose-check.mjs` exit code was 0.
