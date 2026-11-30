# Developer guide

## Workstation setup

Use a Windows graphical desktop, Git, a text editor, and AutoHotkey v2. Windows PowerShell is required for the screenshot helper. The application has no package manager or dependency installation script. Do not run as administrator.

```powershell
git clone https://github.com/test3457890/PulseSuite.git
cd PulseSuite
```

Open src/PulseClick.ahk using AutoHotkey v2 to run the preview. With the official runtime installed, substitute its actual executable path in the commands below.

```powershell
$ahk = 'C:\path\to\AutoHotkey64.exe'
Start-Process -FilePath $ahk -ArgumentList '/ErrorStdOut','/Validate','src/PulseClick.ahk' -Wait -PassThru
Start-Process -FilePath $ahk -ArgumentList '/ErrorStdOut','tests/Schedule.Tests.ahk' -Wait -PassThru
```

Inspect ExitCode for each returned process: zero indicates success. Run from the repository root and preserve the relative includes.

## Development conventions

Keep scheduling logic independent of GUI code. Use meaningful names, explicit inputs, early returns and narrow exception handling. Keep the default dry run and the local-test-only boundary. Treat cancellation and failure paths as first-class behavior. Add regression assertions for changes to the schedule logic and record any GUI acceptance tests.

Do not introduce external app targets, unattended approvals, game evasion, credential collection, privileged automation or arbitrary key injection. Do not commit the unsanitized historical archive, binaries, personal settings or support records.

## Dependency and CI information

The CI workflow pins the checkout action to commit 11bd71901bbe5b1630ceea73d27597364c9af683 and uses AutoHotkey 2.0.32 with a SHA-256 archive check. This is a fixed test configuration, not a claim that this version is the newest. Verify any updated runtime against its publisher's release information and review the archive hash before changing both values.

The Windows validation job runs on pull requests and pushes to main with read-only repository contents permission. The separate screenshot workflow is scoped to a dedicated documentation branch and has contents-write permission specifically to commit PNGs. Review workflow edits carefully. Do not add repository secrets to screenshot runs.

## Screenshots

Use a clean desktop and synthetic sample text. From the repository root:

```powershell
powershell -File scripts/Capture-Screenshots.ps1 -AutoHotkey 'C:\path\to\AutoHotkey64.exe' -OutputDirectory 'docs/screenshots'
```

The script launches the actual app, selects its process-specific windows, checks expected status text and captures PNGs. It can fail on noninteractive desktops or focus restrictions. Review every generated image manually, discard incomplete captures, and update the gallery only after validating the evidence. See [screenshot provenance](screenshots/README.md).

## Pull requests

Create a focused branch, run the available checks, describe changes and limitations, and request review. Keep the README, security notes, tests and acceptance checklist aligned with actual behavior. See [Contributing](../CONTRIBUTING.md).
