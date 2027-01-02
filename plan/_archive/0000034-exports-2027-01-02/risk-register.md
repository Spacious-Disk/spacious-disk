---
title: "Risk Register - 0000034-exports"
summary: "Risks of export a report."
status: "active"
version: "0.32.0"
---
# Risk Register - 0000034-exports

**Feature:** 0000034-exports
**Version:** 0.32.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A spreadsheet runs a file name as a formula | low | medium | The CSV holds full paths, which start with a slash | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | CSV is enough for a spreadsheet | the user converts it | open |
