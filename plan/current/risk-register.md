---
title: "Risk Register - 0000005-app-project-and-icon"
summary: "Risks of the app project."
status: "active"
version: "0.5.0"
---
# Risk Register - 0000005-app-project-and-icon

**Feature:** 0000005-app-project-and-icon
**Version:** 0.5.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The package and the project drift apart | medium | medium | CI builds both | open |
| R-002 | operational | The human dislikes the icon | medium | low | A script draws it, so a change is quick | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Each contributor has Xcode 26 or later | The project doesn't open | open |
