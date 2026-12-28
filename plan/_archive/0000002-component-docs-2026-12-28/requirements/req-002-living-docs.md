---
title: "Requirement: REQ-002 - living-docs"
summary: "The architecture and data docs match the code."
status: "active"
version: "0.2.0"
---
# Requirement: REQ-002 - living-docs

**Feature:** 0000002-component-docs
**Source:** US-002
**Priority:** must-have

## User Story

As a contributor, I read the architecture and data docs, so that I can change the code safely.

## Functional Requirements
- `docs/architecture.md` describes the parts, the scan flow, and the Trash flow.
- `src/spacious/docs/data-contract.md` lists each preference with its type and default.

## Acceptance Criteria
- [ ] AC-1: Data contract
  - Given the keys in `SettingsKey`
  - When a script compares each key and default with the data contract
  - Then both lists match
- [ ] AC-2: Architecture
  - Given `docs/architecture.md`
  - When a script looks up each type and file that it names
  - Then the source holds every one

## Dependencies
- REQ-001
