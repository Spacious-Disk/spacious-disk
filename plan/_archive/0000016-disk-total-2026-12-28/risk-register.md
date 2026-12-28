---
title: "Risk Register - 0000016-disk-total"
summary: "Risks of the disk total."
status: "active"
version: "0.14.0"
---
# Risk Register - 0000016-disk-total

**Feature:** 0000016-disk-total
**Version:** 0.14.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Copies that share space make the found files larger than Used | medium | low | The app then shows no Unknown item | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | macOS reports the free space of the disk correctly | the Unknown item is too large or too small | open |
