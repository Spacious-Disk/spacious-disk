---
title: "Risk Register - 0000017-root-alias"
summary: "Risks of the startup disk total."
status: "active"
version: "0.15.0"
---
# Risk Register - 0000017-root-alias

**Feature:** 0000017-root-alias
**Version:** 0.15.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A later macOS adds another route to the same files | low | high | The check compares file numbers, so it covers any second name of the top folder | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The second name keeps the same device number and file number as the top folder | the scan counts the disk twice again | open |
