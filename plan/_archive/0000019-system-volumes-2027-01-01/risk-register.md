---
title: "Risk Register - 0000019-system-volumes"
summary: "Risks of system volumes in a disk scan."
status: "active"
version: "0.17.0"
---
# Risk Register - 0000019-system-volumes

**Feature:** 0000019-system-volumes
**Version:** 0.17.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A volume counts twice | low | medium | The app leaves out the startup volume and its data volume, and counts each other volume once | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | macOS mounts its volumes under `/System/Volumes`, and Recovery at `/Volumes/Recovery` | their space stays in the unidentified item | open |
