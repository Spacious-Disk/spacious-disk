---
title: "Risk Register - 0000012-reduce-motion"
summary: "Risks of the reduce motion support."
status: "active"
version: "0.12.0"
---
# Risk Register - 0000012-reduce-motion

**Feature:** 0000012-reduce-motion
**Version:** 0.12.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new animation escapes the rule | low | medium | The rule sits at the top of each window and covers every view below it | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | SwiftUI reports a change of the setting while the app runs | the user has to open the app again | open |
