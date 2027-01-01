# Execution Plan - 0000027-saved-scans

**Feature:** 0000027-saved-scans
**Version:** 0.25.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-saved-scan.md](requirements/req-001-saved-scan.md) | The results of a scan survive a restart |
| [req-002-saved-setting.md](requirements/req-002-saved-setting.md) | The user can turn saved scans off |
| [req-003-changes.md](requirements/req-003-changes.md) | A new scan shows what changed since the last one |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

A new property list for each location, as `src/spacious/docs/migrations/proposed-saved-scans.md` describes. The change adds data and removes none.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Saved scans and changes | src/spacious/tests/SavedScanTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | 5d4f8b9 | U1 |
| src/spacious/Views/ResultsView.swift | aaf9d2e | U1 |
| src/spacious/Views/ItemRow.swift | 89e35dc | U1 |
| src/spacious/Settings/SettingsView.swift | d7de4e0 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Settings, src/spacious/Views, src/spacious/tests/SavedScanTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, src/spacious/docs, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The last scan is the useful point to compare with | users ask for a longer history |

## Open Questions

None.
