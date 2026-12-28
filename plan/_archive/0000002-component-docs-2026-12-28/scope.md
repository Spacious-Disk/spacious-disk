---
title: "Scope - 0000002-component-docs"
summary: "What this feature documents and leaves alone."
status: "active"
version: "0.2.0"
---
# Scope - 0000002-component-docs

**Feature:** 0000002-component-docs
**Version:** 0.2.0

## In Scope

- `src/spacious/component.yml`
- `src/spacious/docs/data-contract.md`
- `docs/architecture.md` and its manifest
- The `exclude` list in `Package.swift`
- The version policy in `product.yml`

## Out of Scope

- Any change to app behaviour

## Deferred

- Unit tests, a Swift CI job, and any fix to `applyRemoval`, to 0000003. CI can't catch a Swift build failure until then.
- Scan speed and memory targets, to 0000004. They block no work here.
