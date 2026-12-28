# Acceptance Evidence - 0000012-reduce-motion

**Decision:** accepted by the agent. All 4 criteria pass.

## Checks

- `swift test` passes 63 of 63 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. The report holds no real finding.

## Execution

- A program took 16 pictures of three real views, with the rule on and off, on a temporary folder.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One inline cycle changed no file. The final `prose-check.mjs` exit code was 0.
