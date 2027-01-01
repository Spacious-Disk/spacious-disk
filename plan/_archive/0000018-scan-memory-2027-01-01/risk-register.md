---
title: "Risk Register - 0000018-scan-memory"
summary: "Risks of lower memory use in scans."
status: "active"
version: "0.16.0"
---
# Risk Register - 0000018-scan-memory

**Feature:** 0000018-scan-memory
**Version:** 0.16.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A rebuilt path differs from the real one | low | high | A test checks odd names, and the removal tests cover the Trash | open |
| R-002 | technical | Other work in the test run disturbs the memory test | medium | low | The limit leaves room on both sides | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The path of a folder and the name of a file are enough to find the file | Show in Finder, Quick Look, and the Trash would miss it | open |
