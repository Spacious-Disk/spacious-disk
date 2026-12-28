# Acceptance Evidence - 0000015-results-scrollbars

**Decision:** accepted by the agent. All 5 criteria pass.

## Checks

- `swift test` passes 65 of 65 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. The report holds no real finding.

## Execution

- A program opened the real window on a temporary folder with three locked folders, and repeated the fault from the screenshot.
- After the fix, the same program showed every part of the window at two sizes.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One inline cycle changed no file. The final `prose-check.mjs` exit code was 0.
