---
title: "Risk Register - 0000022-reuse-scan"
summary: "Risks of reuse a disk scan for its folders."
status: "active"
version: "0.20.0"
---
# Risk Register - 0000022-reuse-scan

**Feature:** 0000022-reuse-scan
**Version:** 0.20.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A removal counts twice in a shared tree | medium | medium | The app changes a shared tree once, and the other locations only refresh their lists | open |
| R-002 | technical | A folder that the scan skipped looks empty | medium | medium | The location asks for its own scan in that case | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The user accepts results as old as the disk scan | they press Rescan | open |
