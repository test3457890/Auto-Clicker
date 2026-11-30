# Privacy

## Public preview runtime

The current PulseClick source creates a local GUI and its own sample text box. It holds the schedule, selected key, target handle, dry-run setting, status and session dispatch count in process memory. The published runtime source contains no network calls, telemetry, accounts, persistent logs, settings database, or automatic uploading. It does not inspect arbitrary external windows for their contents.

The source registers cancellation and quit hotkeys through AutoHotkey. It is not a general key recorder. Text typed into the bundled edit control stays in that control during the session. Do not enter sensitive information into the test window.

## External components and development tools

AutoHotkey, Windows, GitHub, and any downloaded tools are separate products with their own behavior and policies. The developer screenshot script captures windows belonging to the launched app and saves PNG files to a local directory; the dedicated CI workflow commits those images to the public repository. Use only synthetic sample text and verify every image before public upload. Public repository activity and issue submissions are handled by GitHub.

## Data retention and removal

The application does not implement persistent storage or a server-side retention service. Windows and other tools may maintain their own diagnostics. Close the app to end its session; remove downloaded source and locally generated screenshots when no longer needed. Public Git history and GitHub records are not automatically erased when a file is deleted.

This describes current source behavior, not an independent privacy audit or a guarantee about third-party software.
