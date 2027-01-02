---
title: "Requirement: REQ-001 - formats"
summary: "The app writes CSV, HTML, and PDF."
status: "active"
version: "0.32.0"
---
# Requirement: REQ-001 - formats

**Feature:** 0000034-exports
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I save a report of a folder, so that I can share it or open it in a spreadsheet.

## Functional Requirements
- CSV holds one line for each item, with the size in bytes.
- HTML and PDF show the folders, the largest files, and the kinds.

## Acceptance Criteria
- [ ] AC-1: CSV
  - Given names with commas, quotes, and line breaks
  - When the user exports CSV
  - Then each name reads back unchanged
- [ ] AC-2: HTML
  - Given a name that holds HTML
  - When the user exports HTML
  - Then the page shows it as text
- [ ] AC-3: PDF
  - Given a scan with many files
  - When the user exports PDF
  - Then the file has several pages

## Dependencies
- None
