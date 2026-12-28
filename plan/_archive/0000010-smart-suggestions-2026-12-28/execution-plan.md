# Execution Plan - 0000010-smart-suggestions

**Feature:** 0000010-smart-suggestions
**Version:** 0.10.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-find.md](requirements/req-001-find.md) | The app finds large items that people often remove |
| [req-002-view.md](requirements/req-002-view.md) | The results show the suggestions with a note on each group |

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
| ScanModel.swift changes | src/spacious/tests/SuggestionsTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | b95d747 | U1 |
| src/spacious/Views/ResultsView.swift | 443bf0a | U2 |
| src/spacious/Views/LargestFilesView.swift | 443bf0a | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/Suggestions.swift, src/spacious/Model/ScanModel.swift, src/spacious/tests/SuggestionsTests.swift | 1 | The view needs the groups | none |
| U2 | U1 | src/spacious/Views/SuggestionsView.swift, src/spacious/Views/ResultsView.swift | 2 | The docs describe the view | none |
| U3 living docs | U2 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 3 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The five places keep their paths in later macOS versions | a group stays empty |

## Open Questions

None.
