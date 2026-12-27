---
title: "Requirement: REQ-001 - build-and-launch"
summary: "The app builds, launches, and scans a folder."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - build-and-launch

**Feature:** 0000001-build-and-run
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I build and launch the app, so that I can see what fills a folder.

## Functional Requirements
- `Package.swift` names `src/spacious` as the source path.
- `SettingsView.swift` compiles with its header and footer text unchanged.

## Acceptance Criteria
- [ ] AC-1: Build
  - Given a clean clone and the Xcode toolchain
  - When a contributor runs `swift build`
  - Then the command exits 0 with no errors
- [ ] AC-2: Launch
  - Given the bundle from `./scripts/make-app.sh`
  - When the user opens it through Launch Services
  - Then the app process runs and shows a window
- [ ] AC-3: Scan
  - Given a temporary folder with files of known sizes
  - When `DiskScanner` scans it
  - Then the result lists the children biggest first and the total equals their sum

## Dependencies
- None
