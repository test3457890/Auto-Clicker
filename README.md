# PulseSuite

PulseSuite is a Windows desktop automation research project using AutoHotkey v2. This repository contains the public PulseClick source preview, adapted from the recovered original PulseSuite project.

## Public preview

- Native Windows desktop interface based on the original PulseClick one-shot screen.
- Scheduled Enter or NumpadEnter input to a bundled local test window only.
- Five-second test mode, one-shot execution, dry-run default and confirmation.
- Cancel and quit controls, focus and process checks, and stale-schedule expiry.
- No external application targets, background approval loops, gaming modules, embedded credentials or persistent input logs.

The full original archive has not been published. The hub, broader localization and theming, recurring automation, macro recorder, gaming module, installer and integrity utilities are not part of this preview. It is a deliberately limited source adaptation, not the complete original suite or a production release.

## Documentation

[Documentation index](docs/README.md) | [User guide](docs/USER_GUIDE.md) | [Developer guide](docs/DEVELOPMENT.md) | [Architecture](docs/ARCHITECTURE.md)

[Validation](docs/VALIDATION.md) | [Troubleshooting](docs/TROUBLESHOOTING.md) | [Roadmap](docs/ROADMAP.md) | [Release process](docs/RELEASE.md)

[Security](SECURITY.md) | [Privacy](PRIVACY.md) | [Contributing](CONTRIBUTING.md) | [Changelog](CHANGELOG.md)

## Application screenshots

See the [screenshot gallery and provenance](docs/screenshots/README.md) for individual image links and capture limitations. Captured from the running Windows application in the [Windows screenshot workflow](https://github.com/test3457890/PulseSuite/actions/runs/46339742643). These are actual window captures of the public PulseClick preview, not mockups.

### Main interface

![PulseClick main interface](docs/screenshots/01-main-interface.png)

### Local test window and target selection

![Local test window](docs/screenshots/02-local-test-window.png)

![Target ready](docs/screenshots/03-target-ready.png)

### Scheduled action, cancellation and dry-run completion

![Armed schedule](docs/screenshots/04-armed-schedule.png)

![Canceled schedule](docs/screenshots/05-canceled.png)

![Completed dry run](docs/screenshots/06-dry-run-completed.png)

## Run from source

1. On Windows, install AutoHotkey v2 from https://www.autohotkey.com/ using the official distribution.
2. Download this repository or clone it.
3. Open `src/PulseClick.ahk` with AutoHotkey v2 as a standard user. No administrator access is needed.
4. Click Open test target, set the local time or use Test in 5 seconds, confirm, and focus the bundled test text box. Dry run is on by default.
5. Cancel with Ctrl+Alt+C or quit with Ctrl+Alt+Q.

## Source layout

| Path | Purpose |
| --- | --- |
| src/PulseClick.ahk | Desktop interface and bounded local input |
| src/Schedule.ahk | One-shot scheduling logic adapted from the original |
| tests/Schedule.Tests.ahk | Scheduling regression tests |
| .github/workflows/windows-validation.yml | Windows syntax and unit-test workflow |
| docs/VALIDATION.md | Manual acceptance and screenshot checklist |
| SECURITY.md | Public preview scope and limitations |

## Validation status

The source is a preview. [Windows syntax and scheduling validation](https://github.com/test3457890/PulseSuite/actions/runs/46339851061) passed, including 11 scheduler assertions. Consult the Actions tab for subsequent checks. Live Windows screenshots of the idle, target-ready, armed, canceled and successful dry-run states are available above. Full manual acceptance, real-key dispatch verification and compiled releases are pending. See [validation instructions](docs/VALIDATION.md).

## Licensing

No public software license has yet been selected. Public source visibility does not by itself grant redistribution rights.
