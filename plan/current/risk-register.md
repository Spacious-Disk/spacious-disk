---
title: "Risk Register - 0000007-chart-hover-selection"
summary: "Risks of the chart hover."
status: "active"
version: "0.7.0"
---
# Risk Register - 0000007-chart-hover-selection

**Feature:** 0000007-chart-hover-selection
**Version:** 0.7.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The angle maths and the drawn chart disagree | medium | medium | The agent compares both on a rendered chart | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Swift Charts keeps drawing sectors clockwise from the top | the highlight lands on the wrong segment | open |
