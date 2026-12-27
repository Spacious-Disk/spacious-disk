---
title: "Risk Register - 0000001-build-and-run"
summary: "Risks of the first build."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000001-build-and-run

**Feature:** 0000001-build-and-run
**Version:** 0.1.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The app builds but shows a layout fault | medium | medium | The report lists the visual check as open for the human | open |
| R-002 | operational | The Command Line Tools toolchain cannot build SwiftUI macros | high | low | `README.md` states the `DEVELOPER_DIR` setting | open |
| R-003 | operational | The bundle ID changes after a release | low | medium | ADR-0003 fixes the ID before the first release | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A contributor has Xcode 26 or later | The build fails on the macOS 26 APIs | open |
