---
title: "Risk Register - 0000009-hard-link-dedup"
summary: "Risks of the hard link count."
status: "active"
version: "0.9.0"
---
# Risk Register - 0000009-hard-link-dedup

**Feature:** 0000009-hard-link-dedup
**Version:** 0.9.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Parallel branches count the same file twice | medium | medium | One lock guards the register, and a test uses links in many branches | open |
| R-002 | technical | The scan gets slower | low | medium | The agent times 100,000 files before and after | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | macOS reports the right link count | the scan counts a file twice, as before | open |
