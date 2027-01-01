---
title: "Risk Register - 0000027-saved-scans"
summary: "Risks of remember the last scan."
status: "active"
version: "0.25.0"
---
# Risk Register - 0000027-saved-scans

**Feature:** 0000027-saved-scans
**Version:** 0.25.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The file shows private names to another user | low | medium | The folder and the file are open to the user account only | open |
| R-002 | technical | Old results mislead the user | medium | low | The window shows the date of the scan | open |
| R-003 | technical | A large tree makes the save slow | medium | low | The app folds small items and writes the file off the main actor | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The last scan is the useful point to compare with | users ask for a longer history | open |
