---
title: "Risk Register - 0000025-external-disks"
summary: "Risks of list external disks."
status: "active"
version: "0.23.0"
---
# Risk Register - 0000025-external-disks

**Feature:** 0000025-external-disks
**Version:** 0.23.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new disk has the name of an old one | low | medium | The app drops the results of a disk when it goes away | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Users scan network disks rarely | they use the folder picker | open |
