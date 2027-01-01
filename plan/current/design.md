# Design - 0000026-file-filter

## Feature
- Problem: The list mixes films, archives, and apps, so old films are hard to find.
- Adoption mode: standard-iterative
- Feature ID: 0000026-file-filter
- Discovery: see `plan/current/discovery.md`
- Version: 0.23.0 to 0.24.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I narrow the list to old videos, so that I find files I no longer need.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: no new access to files
- Data privacy: names and sizes stay on this Mac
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
- docs/
- SpaciousDisk.xcodeproj/
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: The Largest Files view and a new `FileFilter` type
- Out: A search through every file on the disk
- Deferred: none

## Assumptions
- The extension tells the kind of a file - impact if wrong: the file lands under Other

## Risks
- The user expects a search of the whole disk (likelihood medium, impact low). The bar says how many files the filter covers.

## Dependencies
- Upstream: ADR-0019
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - filter | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:24 PM UTC
