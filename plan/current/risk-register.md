---
title: "Risk Register - 0000029-treemap"
summary: "Risks of show folders as a treemap."
status: "active"
version: "0.27.0"
---
# Risk Register - 0000029-treemap

**Feature:** 0000029-treemap
**Version:** 0.27.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A large folder takes long to draw | low | medium | The layout stops at four levels and skips tiny areas | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Four levels are enough at one time | the user opens a folder to see more | open |
