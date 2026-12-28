# Acceptance Evidence - 0000006-skipped-folder-count

**Decision:** accepted by the agent. All 5 criteria pass.

## Checks

- `swift test` passes 33 of 33 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 1. The reviewer questioned how the scan recognises a missing folder.

## Security

No critical, high, or medium finding. One low finding stands.

## Execution

- Tests scanned temporary folders only.
- The agent rendered the notice offscreen in light mode.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One cycle changed four files. The final `prose-check.mjs` exit code was 0.
