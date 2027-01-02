# Execution Plan - 0000029-treemap

**Feature:** 0000029-treemap
**Version:** 0.27.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-layout.md](requirements/req-001-layout.md) | The areas match the sizes |
| [req-002-switch.md](requirements/req-002-switch.md) | The user switches between the list and the treemap |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

One new preference, `folderStyle`.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Layout and lookup | src/spacious/tests/TreemapTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Views/ResultsView.swift | 16024a0 | U1 |
| src/spacious/Views/MenuCommands.swift | f96e9c5 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/Treemap.swift, src/spacious/Views/TreemapView.swift, src/spacious/tests/TreemapTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Four levels are enough at one time | the user opens a folder to see more |

## Open Questions

None.
