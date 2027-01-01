# Acceptance Evidence - 0000017-root-alias

**Decision:** accepted by the agent. All 3 criteria pass.

## Checks

- `swift test` passes 76 of 76 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. One low finding stands.

## Execution

- The human's screenshot of 0.14.0 shows 805.94 GB, with 401.89 GB in `/.nofollow`.
- The same scan with the fix gives 487.84 GB and takes 120 s.
- A separate count outside the app found 390.51 GB in readable files. The fixed scan found 389.16 GB.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One inline cycle changed two files. The final `prose-check.mjs` exit code was 0.
