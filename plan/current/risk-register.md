---
title: "Risk Register - 0000003-scanner-unit-tests"
summary: "Risks of the first unit tests."
status: "active"
version: "0.3.0"
---
# Risk Register - 0000003-scanner-unit-tests

**Feature:** 0000003-scanner-unit-tests
**Version:** 0.3.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A test touches the human's files | low | high | Each test builds its own temporary folder and never calls `trashItem` | mitigated |
| R-002 | technical | The CI runner's Swift version rejects the code | medium | medium | The PR run shows it before the merge | open |
| R-003 | compliance | The squash merge publishes a personal address again | high | medium | The agent holds the merge until it can read the email setting | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A GitHub macOS runner has Xcode 26 or later | The CI job can't build the app | open |
