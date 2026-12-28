---
title: "Risk Register - 0000002-component-docs"
summary: "Risks of the component docs."
status: "active"
version: "0.2.0"
---
# Risk Register - 0000002-component-docs

**Feature:** 0000002-component-docs
**Version:** 0.2.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The docs drift from the code | medium | medium | The doc manifest lists the source paths that require an update | mitigated |
| R-002 | technical | The manifest triggers a package warning | high | low | `Package.swift` excludes the file | open |
| R-003 | compliance | A squash merge publishes a personal address again | low | medium | The human changed the email setting, and the agent checks the author after the merge | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | One component is enough for the app | A later feature splits the manifest | open |
