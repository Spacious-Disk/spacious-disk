---
title: "Risk Register - 0000010-smart-suggestions"
summary: "Risks of the suggestions view."
status: "active"
version: "0.10.0"
---
# Risk Register - 0000010-smart-suggestions

**Feature:** 0000010-smart-suggestions
**Version:** 0.10.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The user removes a backup that they need | low | high | The note says that a backup can be the only copy. The app selects nothing and moves items to the Trash | open |
| R-002 | technical | The search slows a scan | low | medium | It runs off the main thread, and the agent times it | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The five places keep their paths in later macOS versions | a group stays empty | open |
