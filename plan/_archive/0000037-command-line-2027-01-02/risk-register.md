---
title: "Risk Register - 0000037-command-line"
summary: "Risks of scan from the command line."
status: "active"
version: "0.35.0"
---
# Risk Register - 0000037-command-line

**Feature:** 0000037-command-line
**Version:** 0.35.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A normal start of the app opens no window | low | high | Only the first argument `scan`, `--help`, or `--version` starts the command | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The user can edit a launchd file | the guide gives a complete one | open |
