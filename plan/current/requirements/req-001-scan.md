---
title: "Requirement: REQ-001 - scan"
summary: "A command scans a folder and writes a report."
status: "active"
version: "0.35.0"
---
# Requirement: REQ-001 - scan

**Feature:** 0000037-command-line
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I run a scan from Terminal or a schedule, so that I get a report without opening the app.

## Functional Requirements
- The command writes text, CSV, HTML, or PDF, to a file or to the terminal.
- An option adds the scan to the history.

## Acceptance Criteria
- [ ] AC-1: Report
  - Given a folder with files
  - When the user runs `scan` with `--output report.csv`
  - Then the file holds the report and the exit code is 0
- [ ] AC-2: Safety
  - Given an output file that exists
  - When the user runs the command without `--replace`
  - Then the file stays as it is and the exit code is 1
- [ ] AC-3: Mistakes
  - Given a wrong option or a missing folder
  - When the user runs the command
  - Then a message names the mistake and the exit code is not 0

## Dependencies
- None
