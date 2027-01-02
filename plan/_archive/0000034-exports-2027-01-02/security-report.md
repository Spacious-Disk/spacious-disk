---
title: "Security Report - 0000034-exports"
summary: "Security review of the exports."
status: "active"
version: "0.32.0"
---
# Security Report - 0000034-exports

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A file name could carry HTML or a formula into a report | `src/spacious/Model/Report.swift` | Medium | The HTML escapes each name, and each CSV path starts with a slash |
| A report lists private file names | `src/spacious/Views/ExportSheet.swift` | Low | The user picks the place, and the app sends it nowhere |

## Areas reviewed

- **Injection points:** the HTML escapes five characters and holds no script. The CSV quotes commas, quotes, and line breaks.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the save panel sets the path.
- **Dependency risk:** none added.
- **Data exposure:** a report holds names and sizes, never the content of a file.

## Risk register

- R-001: closed. Each path in the CSV starts with a slash, and a test checks it.
