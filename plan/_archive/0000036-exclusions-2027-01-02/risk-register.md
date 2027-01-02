---
title: "Risk Register - 0000036-exclusions"
summary: "Risks of leave folders and names out of a scan."
status: "active"
version: "0.34.0"
---
# Risk Register - 0000036-exclusions

**Feature:** 0000036-exclusions
**Version:** 0.34.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A forgotten rule hides a large folder | medium | medium | Each result shows a notice with the number of items that the scan left out | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The user starts without a rule | a new preference is empty | open |
