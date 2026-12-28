# Acceptance Evidence - 0000005-app-project-and-icon

**Decision:** accepted by the agent. 4 of 5 criteria pass. The fifth needs the macOS job on the pull request, and the merge waits for it.

## Checks

- `swift test` passes 29 of 29 tests in a clean clone.
- `make-app.sh` exits 0, and the bundle matches 15 of 15 facts.
- `make-app.sh` stops if the project and the manifest hold different versions.
- The prose and docs checks exit 0.
- Self-correction cycles in P3: 1. The reviewer found that an archive made in Xcode would carry version 0.0.0.

## Security

No critical, high, or medium finding. Two low findings stand.

## Execution

- The bundle opened as a foreground app with one window. The agent stopped its own process.
- The bundle holds code for Apple silicon and Intel. The agent ran it on Apple silicon only.

## Open for the human

- Look at the icon in Finder and the Dock.
- `HANDOFF.md` section 8 lists the other open checks.

## Search

XcodeGen isn't on this Mac. `which xcodegen` found nothing, and the design doesn't need it.

## Docs edit pass

One cycle changed `README.md`, `HANDOFF.md`, and ADR-0008. It corrected two factual errors. The final `prose-check.mjs` exit code was 0.
