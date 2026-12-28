# Execution Plan - 0000003-scanner-unit-tests

**Feature:** 0000003-scanner-unit-tests
**Version:** 0.3.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-scanner-tests.md](requirements/req-001-scanner-tests.md) | Unit tests cover the scan |
| [req-002-removal.md](requirements/req-002-removal.md) | Sizes and counts stay correct after a removal |
| [req-003-swift-ci.md](requirements/req-003-swift-ci.md) | CI builds and tests the app on macOS |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Speed | The unit suite is fast | under 10 s | `swift test` output |

## API Summary

None.

## Data Model Summary

No stored data changes.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| FileNode.swift changes | none found before this feature | U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| Package.swift | 8b66177 | U1 |
| src/spacious/Model/FileNode.swift | 0fda791 | U2 |
| src/spacious/component.yml | 8b66177 | U4 |
| docs/architecture.md | 8b66177 | U4 |
| README.md | 8b66177 | U4 |
| product.yml | 8b66177 | U4 |
| src/spacious/tests/ | new | U1, U2 |
| .github/workflows/swift.yml | new | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | Package.swift, src/spacious/tests/DiskScannerTests.swift, src/spacious/tests/TempFolder.swift | 1 | Later units need the test target | .build |
| U2 | U1 | src/spacious/Model/FileNode.swift, src/spacious/tests/RemovalTests.swift | 2 | It uses the test target | .build |
| U3 | U2 | .github/workflows/swift.yml | 3 | CI runs the finished suite | none |
| U4 living docs | U3 | docs/, README.md, product.yml, src/spacious/component.yml | 4 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A GitHub macOS runner has Xcode 26 or later | The CI job can't build the app |

## Open Questions

None.
