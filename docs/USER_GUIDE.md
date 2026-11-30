# PulseSuite user guide

## What the preview does

PulseClick schedules a single Enter or NumpadEnter action in its own bundled test text box. It is a local Windows automation demonstration, not a general-purpose clicker, macro recorder, external application controller or command approval tool.

## Requirements and installation

- Windows with a graphical desktop and AutoHotkey v2. The hosted Windows runner has been tested; individual Windows editions, architectures and configurations are not certified.
- A standard user account. Do not run the preview as administrator.
- Download the repository source ZIP from GitHub or clone it with Git.
- Install AutoHotkey v2 from https://www.autohotkey.com/. Follow the publisher's installation and verification instructions.
- Keep the files under src together; open src/PulseClick.ahk using AutoHotkey v2. No installer or compiled PulseSuite executable is provided.

## First run

1. Open PulseClick. Dry run is checked by default.
2. Select Open test target. The program opens its own text box containing sample text.
3. Leave dry run checked. Select Enter or NumpadEnter, then select Test in 5 seconds.
4. Read the confirmation and select Yes only if you intend to run the test.
5. Focus the text box inside the bundled test window.
6. At the due time, the status should indicate Dry run passed. No input sent. The text should be unchanged.

The five-second test interval begins after confirmation. No action is dispatched if the target or focused control does not match the expected local test window at execution time.

## Scheduled run

Enter a time in 24-hour HH:mm format. For example, 14:30 means 2:30 PM according to the computer's local clock. If that minute has already started or passed, the next occurrence is tomorrow. Select Arm schedule, confirm, and focus the local test text box before the due time. A schedule does not repeat; arm each subsequent test separately.

To test actual input, uncheck Dry run only in the bundled harmless test window and repeat. Expect one newline if dispatch works as intended. The application reports dispatch, not independently verified text delivery. Both key variants still require full manual acceptance.

## Controls

| Control | Function |
| --- | --- |
| Local time | 24-hour schedule |
| Key to press | Enter or NumpadEnter |
| Dry run | Verify the target without sending input |
| Open test target | Open and select the bundled window |
| Arm schedule | Confirm one future action |
| Test in 5 seconds | Confirm one short-delay action |
| Cancel | Disarm a pending action |
| Ctrl+Alt+C | Request cancellation |
| Ctrl+Alt+Q | Quit the application |

Configuration controls are disabled while armed. Closing the test window requests cancellation and clears the target. Closing PulseClick exits the process. Cancellation cannot undo an already dispatched input.

## Safety and limitations

Keep the target text box focused at the scheduled instant. Focus is checked at dispatch, not continuously monitored throughout the waiting period. There is no live countdown, recurrence, external window selection, settings persistence or background service. Sleep, daylight-saving changes and system clock adjustments are not fully validated; re-arm after such changes. A timer over five seconds late expires.

## Exit or remove

Cancel any pending action, then close PulseClick. The script is not installed as a service. Delete the downloaded project folder if no longer needed. AutoHotkey is installed separately and can be removed via Windows Settings if you do not use it for other scripts.

For errors, see [Troubleshooting](TROUBLESHOOTING.md).
