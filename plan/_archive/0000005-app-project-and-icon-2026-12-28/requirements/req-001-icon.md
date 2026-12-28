---
title: "Requirement: REQ-001 - icon"
summary: "The app has an icon."
status: "active"
version: "0.5.0"
---
# Requirement: REQ-001 - icon

**Feature:** 0000005-app-project-and-icon
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see an icon for the app, so that I can find it in Finder and the Dock.

## Functional Requirements
- A script draws the icon in every size that macOS asks for.
- The icon uses the colours of the app.

## Acceptance Criteria
- [ ] AC-1: Sizes
  - Given the asset catalogue
  - When a script reads the images
  - Then each of the 10 slots holds an image of the right size
- [ ] AC-2: Bundle
  - Given the built app
  - When the agent reads its contents
  - Then the bundle holds an icon file and names it in `Info.plist`

## Dependencies
- None
