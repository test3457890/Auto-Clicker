# Security and publication notes

## Current status

PulseSuite is a recovered Windows automation prototype, not a validated security product. This repository contains documentation only. No executable release is available.

## Release requirements

- Require explicit user authorization and a bounded action schedule. Never automate approvals of sensitive or privileged operations.
- Revalidate the selected window and process before each input action; stop on unexpected focus, process or window changes.
- Default to dry run and provide reliable cancellation. Test emergency stops and all error paths in a harmless local test application.
- Remove evasion-oriented gaming features and any functionality intended to defeat third-party restrictions.
- Remove embedded default credentials. Do not equate a launcher argument, local file permissions or an untrusted hash manifest with authentication or sandbox isolation.
- Review the installer and launcher for consent, dependency provenance and unnecessary execution-policy overrides or privilege changes.
- Prevent personal window titles, logs, local settings and archived support records from entering the public repository. Review any retained logging for privacy.
- Verify dependencies, licensing and Windows runtime behavior before publishing an installable release.

## Reporting concerns

Please use GitHub's private vulnerability reporting feature if enabled. Otherwise, do not post sensitive vulnerability details or personal data publicly; request a private reporting channel through a GitHub issue.

The existing archive has been inspected at the source level only. None of the above requirements should be represented as fully validated until corresponding tests have been completed and recorded.
