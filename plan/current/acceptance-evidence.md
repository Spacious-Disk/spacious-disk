# Acceptance Evidence - 0000018-scan-memory

**Decision:** accepted by the agent. All 3 criteria pass.

## Checks

- `swift test` passes 79 of 79 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. One low finding stands.

## Execution

- The new scan of Macintosh HD found 391.06 GB in 2,449,776 items. The old one found 391.40 GB in 2,449,969 items, a few minutes later.
- Both scans skipped 1,049 folders.
- A first version brought back the double count of the startup disk. A new test failed on it, and the check now handles the rebuilt path.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One inline cycle changed two files. The final `prose-check.mjs` exit code was 0.
