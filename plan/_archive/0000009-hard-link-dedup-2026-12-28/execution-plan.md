# Execution Plan - 0000009-hard-link-dedup

**Feature:** 0000009-hard-link-dedup
**Version:** 0.9.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-dedup.md](requirements/req-001-dedup.md) | The scan counts each hard-linked file once |
| [req-002-accuracy.md](requirements/req-002-accuracy.md) | The total matches the disk, and the scan stays fast |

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
| DiskScanner.swift changes | src/spacious/tests/HardLinkTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | b95d747 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/DiskScanner.swift, src/spacious/tests/HardLinkTests.swift | 1 | The docs describe the count | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | macOS reports the right link count | the scan counts a file twice, as before |

## Open Questions

None.
