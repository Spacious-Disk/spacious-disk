---
title: "Risk Register - 0000011-menu-commands"
summary: "Risks of the menu commands."
status: "active"
version: "0.11.0"
---
# Risk Register - 0000011-menu-commands

**Feature:** 0000011-menu-commands
**Version:** 0.11.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Two controls claim one shortcut | medium | low | Each shortcut moves from its button to the menu | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The front window publishes its state to the menu | a command stays grey | open |
