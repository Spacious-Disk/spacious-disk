# Execution Plan - 0000024-trash-size

**Feature:** 0000024-trash-size
**Version:** 0.22.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-trash-notice.md](requirements/req-001-trash-notice.md) | The results show the size of the Trash and open it in Finder |
| [req-002-trash-refresh.md](requirements/req-002-trash-refresh.md) | The size follows what the user does in Finder |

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
| Size of the Trash | src/spacious/tests/TrashTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | 3137f11 | U1 |
| src/spacious/Model/FileNode.swift | 3137f11 | U1 |
| src/spacious/Views/AccessNotice.swift | 5a30258 | U1 |
| src/spacious/Views/ResultsView.swift | f96e9c5 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/tests/TrashTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The user empties the Trash in Finder | the notice stays |

## Open Questions

None.
