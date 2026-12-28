# Design - 0000002-component-docs

## Feature
- Problem: a contributor can't see what the app owns or how its parts fit. The component has no manifest, and `docs/` has no architecture page.
- Adoption mode: standard-iterative
- Feature ID: 0000002-component-docs
- Discovery: see `plan/current/discovery.md`
- Version: 0.1.0 to 0.2.0

## Product Layer
- User stories:
  - US-001: As a contributor, I read one manifest, so that I know what `spacious` does and does not do.
  - US-002: As a contributor, I read the architecture and data docs, so that I can change the code safely.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable to docs
- Availability target: not applicable to a desktop app
- Scalability target: deferred - recorded in scope
- Security: no sign-in and no network. The app runs with the user's own file access.
- Data privacy: the docs name no user data. Scan results stay in memory.
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Swift 6 tools in Swift 5 mode, SwiftUI, Swift Charts, no database, GitHub Actions. Build target: local
- Components: `spacious`, the macOS app
- Data ownership: `spacious` owns its `UserDefaults` preferences
- Deployment: an ad-hoc signed bundle at `build/Spacious Disk.app`
- API versioning: not applicable

## Component Paths
- src/spacious/
- scripts/
- docs/
- Package.swift
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: `component.yml`, the data contract, the architecture doc, the package `exclude` list, and the version policy
- Out: any change to app behaviour
- Deferred:
  - Unit tests, a Swift CI job, and any fix to `applyRemoval`, to 0000003
  - Scan speed and memory targets, to 0000004

## Assumptions
- One component is enough for the app - impact if wrong: a later feature splits the manifest

## Risks
- The docs drift from the code (likelihood medium, impact medium). The doc manifests list the source paths that require an update.
- The manifest triggers a package warning (likelihood high, impact low). `Package.swift` excludes the file.

## Dependencies
- Upstream: 0000001-build-and-run
- Downstream: every later roadmap row
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - component-manifest | ravintio-orchestrator | The light run covers one manifest |
| REQ-002 - living-docs | ravintio-orchestrator | The light run covers two docs |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 12:05 AM UTC
