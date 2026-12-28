---
title: "ADR 0011: Preview files with the SwiftUI Quick Look modifier"
summary: "The app uses the SwiftUI Quick Look modifier, and the open panel follows the selection."
status: "accepted"
component: "spacious"
version: "0.8.0"
---
# ADR-0011 - Preview files with the SwiftUI Quick Look modifier

**Feature:** 0000008-quick-look
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T03:04:03Z

## Context

The roadmap asks for a preview of the selected file with the spacebar, as in Finder.

## Decision

- The app uses `quickLookPreview` from Apple's QuickLook framework.
- One view modifier handles the spacebar and the panel for both result views.
- The open panel follows the selection, as it does in Finder.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Drive `QLPreviewPanel` from AppKit | Full control of the panel | Needs a responder class | The SwiftUI modifier covers the need |
| Show the preview in the window | No extra panel | Takes room from the results | Mac users expect the system panel |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains `QuickLook.swift` |

## Consequences

**Positive:**
- The user can check a file before they remove it.

**Negative:**
- The spacebar works only while the list or the table has the focus.

**Risks:**
- A preview runs a system extension on the file. macOS keeps that extension in a sandbox.

## Related ADRs

- None
