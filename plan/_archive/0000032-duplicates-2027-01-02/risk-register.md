---
title: "Risk Register - 0000032-duplicates"
summary: "Risks of find duplicate files."
status: "active"
version: "0.30.0"
---
# Risk Register - 0000032-duplicates

**Feature:** 0000032-duplicates
**Version:** 0.30.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The user removes a file that an app needs | low | high | The app leaves out the Library, bundles, and system folders by default, and a move goes to the Trash | open |
| R-002 | technical | The search reads many gigabytes | medium | medium | Most files drop out after the size and the sample, and the user can stop the search | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Two files with the same SHA-256 digest have the same content | none in practice | open |
