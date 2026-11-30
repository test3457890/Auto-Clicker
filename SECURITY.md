# Security and public preview scope

PulseSuite's published preview is intended for authorized local software testing. It does not target other programs or automate approvals. The test window and its edit control belong to the same application.

## Controls

- One explicitly confirmed scheduled action, dry run enabled by default.
- No arbitrary key strings, external window selection or global Send calls.
- Checks active target, owning process and focused test control before dispatch.
- Cancellation, one-shot consumption and expiry for delayed runs.
- No hardcoded credentials, automatic installation, network calls, elevation, or persistent logs in the preview application.

These are design controls, not independent security guarantees. The app is not a sandbox or a security boundary. AutoHotkey itself is an external dependency. The original archive is retained separately; do not redistribute its unsanitized contents.

## Threat model and limitations

The preview addresses accidental duplicate scheduling and dispatch to an unintended window by limiting the target to its own edit control and consuming the schedule once. Focus and process identity are checked at execution time, not continuously. Windows focus changes, clock adjustments and cancellation races near execution remain areas for testing. Cancellation cannot undo a completed action. The program reports dispatch rather than confirmed key delivery.

The Windows operating system and AutoHotkey runtime are trusted dependencies. The CI configuration verifies its selected runtime ZIP against a pinned SHA-256 value; this is not proof that every installation or dependency is safe. The screenshot workflow has scoped repository-write access for publishing PNGs; runtime application code has no such integration.

See [architecture](docs/ARCHITECTURE.md) and [privacy](PRIVACY.md) for boundaries and data handling.

## Reporting and release readiness

Use a GitHub issue for non-sensitive concerns; request a private reporting channel for sensitive information. Do not post credentials, personal information or exploit details publicly.

Automated Windows checks and interactive acceptance are documented in [Validation](docs/VALIDATION.md). Release criteria appear in [Release process](docs/RELEASE.md). No independent audit or signed distribution is claimed.
