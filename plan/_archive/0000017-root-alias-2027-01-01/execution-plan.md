# Execution Plan - 0000017-root-alias

**Feature:** 0000017-root-alias
**Version:** 0.15.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-count-once.md](requirements/req-001-count-once.md) | A scan of the startup disk counts each file once |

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
| The second name of the top folder | src/spacious/tests/RootAliasTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | e860aac | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/DiskScanner.swift, src/spacious/tests/RootAliasTests.swift | 1 | The docs describe the check | none |
| U2 living docs | U1 | HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The second name keeps the same device number and file number as the top folder | the scan counts the disk twice again |

## Open Questions

None.
