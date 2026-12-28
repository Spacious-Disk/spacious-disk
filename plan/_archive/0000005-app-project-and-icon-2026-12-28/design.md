# Design - 0000005-app-project-and-icon

## Feature
- Problem: the app shows a blank icon in Finder and the Dock, and a script writes its bundle by hand. A Mac user can't recognise the app.
- Adoption mode: standard-iterative
- Feature ID: 0000005-app-project-and-icon
- Discovery: see `plan/current/discovery.md`
- Version: 0.4.0 to 0.5.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see an icon for the app, so that I can find it in Finder and the Dock.
  - US-002: As a contributor, I open an Xcode project, so that I can build the real app bundle.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable to a desktop app
- Scalability target: not applicable
- Security: the app stays outside the sandbox and gains the hardened runtime
- Data privacy: no user data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Swift 6 tools in Swift 5 mode, SwiftUI, Swift Charts, Swift Testing, no database, GitHub Actions. Build target: local
- Components: `spacious`, the macOS app
- Data ownership: `spacious` owns its `UserDefaults` preferences
- Deployment: an ad-hoc signed bundle at `build/Spacious Disk.app`
- API versioning: not applicable

## Component Paths
- src/spacious/
- scripts/
- docs/
- SpaciousDisk.xcodeproj/
- .github/workflows/
- Package.swift
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: the Xcode project, the asset catalogue, the icon and the script that draws it, the entitlements, and the build script
- Out: a new bundle ID and a new target name
- Deferred: Developer ID signing and notarisation stay with the human

## Assumptions
- Each contributor has Xcode 26 or later - impact if wrong: the project doesn't open

## Risks
- The package and the project drift apart (likelihood medium, impact medium). CI builds both.
- The human dislikes the icon (likelihood medium, impact low). A script draws it, so a change is quick.

## Dependencies
- Upstream: 0000004-verification-checklist
- Downstream: Developer ID signing uses the project
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - icon | ravintio-orchestrator | The light run covers one drawing script |
| REQ-002 - project | ravintio-orchestrator | The light run covers one project file |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 02:39 AM UTC
