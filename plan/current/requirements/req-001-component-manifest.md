---
title: "Requirement: REQ-001 - component-manifest"
summary: "The component has a manifest that matches the code and sets the product version."
status: "active"
version: "0.2.0"
---
# Requirement: REQ-001 - component-manifest

**Feature:** 0000002-component-docs
**Source:** US-001
**Priority:** must-have

## User Story

As a contributor, I read one manifest, so that I know what `spacious` does and does not do.

## Functional Requirements
- `src/spacious/component.yml` holds each top-level field of the pack template.
- `product.yml` takes its version from the manifest.
- `Package.swift` excludes the manifest and the component docs from the target.

## Acceptance Criteria
- [ ] AC-1: Fields
  - Given the pack template
  - When a script compares its top-level fields with the manifest
  - Then no field is missing and no placeholder remains
- [ ] AC-2: Version
  - Given the `max-component-version` policy
  - When `product-version.mjs` runs
  - Then it prints 0.2.0
- [ ] AC-3: Clean build
  - Given a clean clone
  - When a contributor runs `swift build`
  - Then the command exits 0 with no warning about unhandled files

## Dependencies
- None
