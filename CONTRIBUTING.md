# Contributing to PulseSuite

Read the [developer guide](docs/DEVELOPMENT.md), [architecture](docs/ARCHITECTURE.md) and [security scope](SECURITY.md) before proposing a change. No public software license has yet been chosen; do not assume reuse or redistribution rights, and confirm contribution terms with the owner before submitting code.

For defects, provide the exact commit, Windows and AutoHotkey versions, expected and observed behavior, and steps reproducible with the bundled local test window. Use synthetic data. Do not include credentials, personal logs, archived settings or private screenshots.

For changes, use a focused branch and pull request. Describe purpose, scope, tests, limitations and security impact. Keep dry run enabled by default, one-shot execution and the bundled-target boundary intact. Update documentation and add regression coverage where relevant. Run the existing tests and report manual acceptance separately. Do not claim an untested feature is verified.

Changes intended for external command approvals, evasion of restrictions, arbitrary target automation or credential handling are outside the public preview scope.

Use GitHub issues for ordinary problems. Follow SECURITY.md for sensitive reports. A passing CI job is necessary evidence, not a substitute for review or full acceptance.
