---
title: "ADR 0013: Suggest items from five known places"
summary: "The app searches the scan results for five kinds of large item, and the user decides on each removal."
status: "accepted"
component: "spacious"
version: "0.10.0"
---
# ADR-0013 - Suggest items from five known places

**Feature:** 0000010-smart-suggestions
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T03:22:46Z

## Context

The roadmap asks for a panel that lists caches, old downloads, and other common large items. A wrong suggestion can cost the user data.

## Decision

- The app searches the results of the scan. It reads no folder outside the scan.
- The five groups are caches, old downloads, Xcode build data, device backups, and `node_modules` folders.
- An item needs at least 50 MB. A download also needs 180 days since it arrived and since the last change inside it.
- A `node_modules` folder counts only with a `package.json` and a lock file beside it. A package manager can then bring it back.
- Caches of JetBrains IDEs and Android Studio stay out, because they hold Local History.
- The `node_modules` search skips hidden folders, apps, and `~/Library`, because installed tools live there.
- The app selects nothing. Each removal goes to the Trash.
- The app asks before each removal, unless the user turned off that question.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Clean everything with one button | Fast | The user can't judge each item | A mistake can cost data |
| Search fixed folders without a scan | Works before a scan | Reads places that the user did not choose | The user picks what the app reads |
| Let the user edit the rules | Fits every need | Needs settings that nobody has asked for | Five groups cover the request |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains `Suggestions.swift` and `SuggestionsView.swift` |

## Consequences

**Positive:**
- The user finds common large items without a search.

**Negative:**
- The paths of four places live in the source. If macOS moves one, its group stays empty.

**Risks:**
- A user could remove the only copy of a backup. The note warns them, and the Trash keeps the item until the user empties it.

- An app could keep work in its cache that nothing rebuilds. The note asks the user to check.

## Related ADRs

- ADR-0006 - relates to
