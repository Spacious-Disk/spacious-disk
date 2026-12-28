---
title: "Requirement: REQ-002 - project"
summary: "An Xcode project builds the app bundle."
status: "active"
version: "0.5.0"
---
# Requirement: REQ-002 - project

**Feature:** 0000005-app-project-and-icon
**Source:** US-002
**Priority:** must-have

## User Story

As a contributor, I open an Xcode project, so that I can build the real app bundle.

## Functional Requirements
- `SpaciousDisk.xcodeproj` builds `src/spacious` with the bundle ID from ADR-0003.
- `make-app.sh` builds the bundle from the project and sets the version from the manifest.
- `swift build` and `swift test` work as before.

## Acceptance Criteria
- [ ] AC-1: Bundle facts
  - Given a clean clone
  - When `make-app.sh` runs
  - Then the bundle has the right ID, version, minimum system, and entitlements
- [ ] AC-2: Package
  - Given the same clone
  - When `swift test` runs
  - Then each test passes with no warning
- [ ] AC-3: CI
  - Given a pull request
  - When the macOS job runs
  - Then it builds both the package and the bundle

## Dependencies
- REQ-001
