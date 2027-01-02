---
title: "Risk Register - 0000031-scan-search"
summary: "Risks of search the whole scan."
status: "active"
version: "0.29.0"
---
# Risk Register - 0000031-scan-search

**Feature:** 0000031-scan-search
**Version:** 0.29.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A search over a whole disk is slow | medium | medium | The search runs off the main thread and waits for a pause in the typing | open |
| R-002 | technical | The user removes an item twice | low | low | The app drops items inside a selected folder | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Small files that the scan folded away matter less | a note names their number | open |
