---
title: "ADR 0004: Describe the app as one component that sets the version"
summary: "One component.yml covers the whole app, and the product version comes from it."
status: "proposed"
component: "spacious"
version: "0.2.0"
---
# ADR-0004 - Describe the app as one component that sets the version

**Feature:** 0000002-component-docs
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T00:06:31Z

## Context

The app had no manifest, so `product.yml` set its version by hand. The code has folders for the model, settings, theme, and views. All of them compile into one target. The pack allows three component types, and none of them names a desktop app.

## Decision

- One manifest, `src/spacious/component.yml`, covers the whole app.
- The manifest uses the type `microfrontend`, the closest allowed value. Its `systemContext` says that the component is a macOS app.
- `product.yml` uses the `max-component-version` policy, so the manifest sets the product version.
- `Package.swift` excludes the manifest and the component docs from the target.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One manifest per folder | Smaller manifests | The folders share one target and one set of preferences | It would split data that has one owner |
| Keep the explicit version | No policy change | Two files set the version by hand | They could disagree |
| Move the manifest out of `src/spacious` | No `exclude` list | Breaks the pack layout | The pack requires the manifest beside the code |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains a manifest and a data contract |

## Consequences

**Positive:**
- A contributor reads one file to learn what the app does and excludes.

**Negative:**
- Each new non-source file in `src/spacious` needs a place in the `exclude` list.

**Risks:**
- A second component would need its own manifest and a new look at the version policy.

## Related ADRs

- ADR-0003 - extends
