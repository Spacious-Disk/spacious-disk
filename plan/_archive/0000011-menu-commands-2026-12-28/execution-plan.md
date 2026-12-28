# Execution Plan - 0000011-menu-commands

**Feature:** 0000011-menu-commands
**Version:** 0.11.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-menus.md](requirements/req-001-menus.md) | The File and View menus drive the front window |
| [req-002-trash.md](requirements/req-002-trash.md) | `⌘⌫` moves the selection to the Trash |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

No stored data changes.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| The views lose their shortcuts | src/spacious/tests/MenuTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/SpaciousApp.swift | d7de4e0 | U1 |
| src/spacious/Views/ContentView.swift | 0fda791 | U1 |
| src/spacious/Views/SidebarView.swift | 0fda791 | U1 |
| src/spacious/Views/ResultsView.swift | e860aac | U1 |
| src/spacious/Views/LargestFilesView.swift | 443bf0a | U1 |
| src/spacious/Views/SuggestionsView.swift | e860aac | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Views/MenuCommands.swift, src/spacious/SpaciousApp.swift, four views, src/spacious/tests/MenuTests.swift | 1 | The docs describe the menus | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj, plan/backlog | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The front window publishes its state to the menu | a command stays grey |

## Open Questions

None.
