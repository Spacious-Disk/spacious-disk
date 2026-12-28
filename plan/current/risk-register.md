---
title: "Risk Register - 0000015-results-scrollbars"
summary: "Risks of the results layout fix."
status: "active"
version: "0.13.0"
---
# Risk Register - 0000015-results-scrollbars

**Feature:** 0000015-results-scrollbars
**Version:** 0.13.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A short window cuts off the chart | medium | low | The chart card scrolls if it does not fit | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | No other view reports a minimum height above the window height | the same fault returns in that view, and the new frame hides only its lower edge | open |
