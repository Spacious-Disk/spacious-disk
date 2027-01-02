# Execution Plan - 0000033-details-tree

**Feature:** 0000033-details-tree
**Version:** 0.31.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-tree.md](requirements/req-001-tree.md) | A table shows every level of the open folder |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

One more value, `details`, for the preference `folderStyle`.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Order and levels | src/spacious/tests/DetailsTests.swift (new) | U1 |
| Layout | src/spacious/tests/LayoutTests.swift (update) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Views/ResultsView.swift | 847576a | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Views/DetailsView.swift, src/spacious/tests/DetailsTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The user starts with closed folders | one click opens each |

## Open Questions

None.
