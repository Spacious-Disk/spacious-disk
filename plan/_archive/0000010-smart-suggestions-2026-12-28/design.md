# Design - 0000010-smart-suggestions

## Feature
- Problem: the user has to know which large items they can remove. The results rank by size only.
- Adoption mode: standard-iterative
- Feature ID: 0000010-smart-suggestions
- Discovery: see `plan/current/discovery.md`
- Version: 0.9.0 to 0.10.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see large items that people often remove, so that I can free space with less searching.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: the search ends within 0.1 s on 100,000 files
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app suggests items and removes none on its own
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
- In: Five groups of suggestions from the results of a scan, with a note on each group
- Out: Automatic removal, and a scan of places outside the chosen location
- Deferred: none

## Assumptions
- The five places keep their paths in later macOS versions - impact if wrong: a group stays empty

## Risks
- The user removes a backup that they need (likelihood low, impact high). The note says that a backup can be the only copy. The app selects nothing and moves items to the Trash.
- The search slows a scan (likelihood low, impact medium). It runs off the main thread, and the agent times it.

## Dependencies
- Upstream: 0000009-hard-link-dedup
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - find | ravintio-orchestrator | The light run covers it |
| REQ-002 - view | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 03:22 AM UTC
