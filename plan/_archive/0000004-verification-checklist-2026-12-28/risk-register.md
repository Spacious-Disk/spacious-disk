---
title: "Risk Register - 0000004-verification-checklist"
summary: "Risks of the checklist run."
status: "active"
version: "0.4.0"
---
# Risk Register - 0000004-verification-checklist

**Feature:** 0000004-verification-checklist
**Version:** 0.4.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A test moves a file to the human's Trash | low | medium | Each test passes its own move function | mitigated |
| R-002 | technical | A slow CI runner fails a timing test | medium | low | The measurement stays out of the suite | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A temporary folder of 100,000 files behaves like a real one | The speed figure misleads | open |
