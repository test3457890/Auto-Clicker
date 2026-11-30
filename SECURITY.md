# Security and public preview scope

PulseSuite's published preview is intended for authorized local software testing. It does not target other programs or automate approvals. The test window and its edit control belong to the same application.

## Controls

- One explicitly confirmed scheduled action, dry run enabled by default.
- No arbitrary key strings, external window selection or global Send calls.
- Checks active target, owning process and focused test control before dispatch.
- Cancellation, one-shot consumption and expiry for delayed runs.
- No hardcoded credentials, automatic installation, network calls, elevation, or persistent logs in the preview application.

These are design controls, not independent security guarantees. The app is not a sandbox or a security boundary. AutoHotkey itself is an external dependency. The original archive is retained separately; do not redistribute its unsanitized contents.

## Reporting and release readiness

Use a GitHub issue for non-sensitive concerns; request a private reporting channel for sensitive information. Do not post credentials, personal information or exploit details publicly.

Automated Windows checks and interactive acceptance are documented in docs/VALIDATION.md. No independent audit or signed distribution is claimed.
