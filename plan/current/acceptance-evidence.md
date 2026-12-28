# Acceptance Evidence - 0000011-menu-commands

**Decision:** accepted by the agent. 3 of 5 criteria pass. The human must press the keys, because the Mac had a locked screen.

## Checks

- `swift test` passes 62 of 62 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 0

## Security

No critical, high, or medium finding. One low finding stands.

## Execution

- A program read and used the real File and View menus with a temporary folder.
- On the old code, the same program showed no commands, and `⌘⌫` did nothing.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. The agent marked none of them as passed.

## Search

No program was missing.

## Docs edit pass

One inline cycle changed no file. The final `prose-check.mjs` exit code was 0.
