---
title: "Requirement: REQ-002 - rename"
summary: "The app and its docs use the name Spacious Disk."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - rename

**Feature:** 0000001-build-and-run
**Source:** US-002
**Priority:** must-have

## User Story

As a Mac user, I see the name Spacious Disk, so that I can tell the app from other products.

## Functional Requirements
- The bundle, the window, and the docs use the display name.
- The bundle ID follows ADR-0003.

## Acceptance Criteria
- [ ] AC-1: Bundle metadata
  - Given the built bundle
  - When a check reads `Info.plist`
  - Then both name keys read `Spacious Disk` and the ID reads `io.github.spacious-disk.SpaciousDisk`
- [ ] AC-2: Window title
  - Given the source
  - When a check reads the `WindowGroup` title
  - Then it reads `Spacious Disk`
- [ ] AC-3: Docs
  - Given `README.md` and `HANDOFF.md`
  - When a reader follows the build steps
  - Then each path and app name matches the repository

## Dependencies
- REQ-001
