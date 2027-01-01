---
title: "Risk Register - 0000021-skipped-folders"
summary: "Risks of list the skipped folders."
status: "active"
version: "0.19.0"
---
# Risk Register - 0000021-skipped-folders

**Feature:** 0000021-skipped-folders
**Version:** 0.19.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A long list uses memory | low | low | The scan keeps 5,000 paths at most | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | macOS keeps its error codes for both cases | a folder lands in the wrong group | open |
