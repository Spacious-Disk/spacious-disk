# Execution Plan - 0000032-duplicates

**Feature:** 0000032-duplicates
**Version:** 0.30.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-find.md](requirements/req-001-find.md) | The app finds files with the same content |
| [req-002-remove.md](requirements/req-002-remove.md) | A removal always leaves one copy |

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
| Search, selection, and checks | src/spacious/tests/DuplicatesTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | 8d76fd8 | U1 |
| src/spacious/Views/ResultsView.swift | 8d76fd8 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/Duplicates.swift, src/spacious/Views/DuplicatesView.swift, src/spacious/tests/DuplicatesTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Two files with the same SHA-256 digest have the same content | none in practice |

## Open Questions

None.
