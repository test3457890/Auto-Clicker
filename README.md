# PulseSuite | Windows Desktop Automation

PulseSuite is a personal Windows desktop automation project originally developed as an AutoHotkey v2 utility for scheduling keyboard input and reducing repetitive manual interactions. PulseClick is its keyboard automation component.

## Repository status

This repository is currently a documentation-only project overview. The original source archive has been recovered, but application code, installers, binaries and screenshots have not yet been published. The original implementation has not been runtime-tested as part of this review. Do not treat this repository as an installable release.

## Existing prototype capabilities

Source inspection of the recovered prototype identified:

- One-shot scheduled keyboard input for a selected application window.
- Configurable action limits, cooldowns and saved presets.
- Dry-run mode and emergency cancellation controls.
- A Windows desktop interface, status HUD and multilingual UI resources.
- Local INI configuration and activity logging.
- PowerShell-based integrity-checking and project maintenance utilities.

These are capabilities observed in the archived source, not verified security guarantees.

## Intended public scope

The proposed public edition will focus on user-controlled desktop automation, authorized UI testing and repetitive local workflows. It is not intended for bypassing usage limits, account restrictions, security prompts, authentication, CAPTCHAs, game rules or anti-cheat mechanisms. It must not automatically approve privileged operations or AI-generated commands.

## Technical overview

| Component | Technology |
| --- | --- |
| Desktop interface and input automation | AutoHotkey v2 |
| Configuration | Local INI files |
| Maintenance and integrity utilities | PowerShell |
| Original platform | Microsoft Windows |

## Publication and validation checklist

- [x] Recover original project archive.
- [x] Inspect project structure and identify portfolio-relevant functionality.
- [ ] Prepare a sanitized public source edition; exclude evasion-oriented gaming features, personal configuration, logs, support drafts and backups.
- [ ] Review target validation, foreground window changes, emergency stops, action bounds and consent requirements.
- [ ] Remove embedded default credentials and review launcher, installation and privilege behavior.
- [ ] Reconcile inconsistent legacy security and build documentation.
- [ ] Test on Windows with an owned, harmless local test application; verify dry run, cancellation, target changes and failure behavior.
- [ ] Confirm dependency provenance, redistribution rights and an appropriate license.
- [ ] Publish authentic screenshots, source and installation instructions after validation.

## Security and privacy

See [Security and publication notes](SECURITY.md) for the current review status. No claim of sandbox isolation, signed distribution, independent security certification or validated accessibility compliance is made.

## License

No public software license has been selected. The recovered source is not distributed through this repository at present.
