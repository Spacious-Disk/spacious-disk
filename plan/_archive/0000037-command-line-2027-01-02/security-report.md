---
title: "Security Report - 0000037-command-line"
summary: "Security review of the command line."
status: "active"
version: "0.35.0"
---
# Security Report - 0000037-command-line

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The command could overwrite a file | `src/spacious/Model/CommandLine.swift` | Medium | It refuses a file that exists, unless the user adds `--replace` |
| A file name could hold control characters for the terminal | `src/spacious/Model/Report.swift` | Low | The text report replaces them |

## Areas reviewed

- **Injection points:** the command runs no shell, and the text report replaces control characters.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the user names the folder and the file. The command follows both with the rights of that user.
- **Dependency risk:** none added.
- **Data exposure:** a report goes only where the user says.

## Risk register

- R-001: closed. A test covers the arguments that macOS and Xcode pass.
