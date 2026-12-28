# Acceptance Evidence - 0000002-component-docs

**Decision:** accepted by the agent. All 5 criteria pass.

## Checks

- `swift build` and `make-app.sh` exit 0 in a clean clone, with no errors and no warnings.
- The doc check passes. It compares the manifest, the data contract, and the architecture page with the source.
- The prose and docs checks exit 0.
- No unit suite exists yet. Feature 0000003 adds it with a Swift CI job.
- Self-correction cycles in P3: 0.

## Security

No critical, high, or medium finding. Two low findings stand: the ad-hoc signature and the missing sandbox.

## Execution

- `product-version.mjs` printed 0.2.0 from the component manifest.
- The built bundle reports version 0.2.0.
- A scratch run of `FileNode.applyRemoval` showed a wrong item count after a nested removal. Backlog entry 0000014 records it.

## Open for the human

This feature adds no human check. The three checks from 0000001-build-and-run stay open.

## Search

No program was missing.

## Docs edit pass

One cycle changed `README.md`, `docs/architecture.md`, and `src/spacious/component.yml`. It corrected two factual errors about the scan. The final `prose-check.mjs` exit code was 0.
