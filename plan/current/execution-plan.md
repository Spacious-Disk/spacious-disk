# Execution Plan - 0000036-exclusions

**Feature:** 0000036-exclusions
**Version:** 0.34.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-rules.md](requirements/req-001-rules.md) | A scan skips what the rules name |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

A preference `exclusions` and an optional field `excluded` in a saved scan.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Rules and notice | src/spacious/tests/ExclusionsTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | e45201f | U1 |
| src/spacious/Settings/AppSettings.swift | 68f1646 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/Exclusions.swift, src/spacious/Settings/ExclusionSettings.swift, src/spacious/tests/ExclusionsTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The user starts without a rule | a new preference is empty |

## Open Questions

None.
