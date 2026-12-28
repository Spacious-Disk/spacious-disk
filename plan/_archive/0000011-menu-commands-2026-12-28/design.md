# Design - 0000011-menu-commands

## Feature
- Problem: the menu bar shows none of the app's commands, and `⌘⌫` does nothing although the docs name it.
- Adoption mode: standard-iterative
- Feature ID: 0000011-menu-commands
- Discovery: see `plan/current/discovery.md`
- Version: 0.10.0 to 0.11.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I find each command and its shortcut in the menu bar, so that I can work from the keyboard.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: a removal from the menu goes through the same question and the Trash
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
- plan/backlog/

## Scope
- In: Commands in the File and View menus, with their shortcuts
- Out: A Help book, and settings for the shortcuts
- Deferred: none

## Assumptions
- The front window publishes its state to the menu - impact if wrong: a command stays grey

## Risks
- Two controls claim one shortcut (likelihood medium, impact low). Each shortcut moves from its button to the menu.

## Dependencies
- Upstream: 0000010-smart-suggestions
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - menus | ravintio-orchestrator | The light run covers it |
| REQ-002 - trash | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 03:50 AM UTC
