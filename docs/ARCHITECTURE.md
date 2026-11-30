# Architecture

## Scope

The public preview consists of two AutoHotkey v2 source modules and a separate test and screenshot harness. All runtime automation is limited to the application's own edit control.

```mermaid
flowchart TD
    A[PulseClick desktop GUI] --> B[Explicit user confirmation]
    B --> C[OneShot schedule state]
    C --> D[Timer polls local clock]
    D --> E{Due and not expired?}
    E -->|Yes| F[Validate local window, PID and edit control]
    E -->|Expired| G[Clear schedule and report expiry]
    F -->|Failure| H[Report stopped]
    F -->|Dry run| I[Report no input]
    F -->|Confirmed real run| J[Dispatch one key to own edit control]
    A --> K[Cancel or exit]
    K --> C
```

## Components

| Component | Responsibilities |
| --- | --- |
| src/PulseClick.ahk | GUI, test window, confirmation, timer callback, focus checks, bounded dispatch and status |
| src/Schedule.ahk | Local time parsing, next occurrence, one-shot state and late expiry |
| tests/Schedule.Tests.ahk | Isolated regression assertions for the scheduling module |
| scripts/Capture-Screenshots.ps1 | Windows capture harness for the live GUI, restricted to its process and known window titles |
| .github/workflows/windows-validation.yml | Windows syntax validation and scheduling tests |
| .github/workflows/capture-screenshots.yml | Dedicated-branch screenshot capture and PNG publication |

## Scheduling lifecycle

Idle -> confirmed armed -> consumed at due time -> dry run, dispatch, stopped or expired. Cancellation clears Armed and Due and disables the timer. Arm rejects duplicate pending schedules. Poll returns waiting until the due time, then clears the schedule before returning ready or expired. The threshold is strictly greater than five seconds late.

GetNextScheduleTime validates the 24-hour input and combines it with the local date. A time at or before the supplied timestamp rolls forward one day. This is wall-clock scheduling, not a monotonic or timezone-aware service.

## Trust and data boundaries

The runtime GUI and target are in the same process. Before dispatch, the code checks the recorded target handle against the owned window, verifies the foreground window, verifies the PID against the current process and verifies focus on the owned edit control. Only two fixed key values are accepted. The direct control-send call is not a global keyboard send.

The status string, schedule, selected key, target and dispatch count are session memory. The preview has no configuration database, network API, persistent logs, plugins or service. The screenshot harness and CI are distinct development tools and may access repository and runner resources. See [Privacy](../PRIVACY.md).

## Residual risks

Windows focus may change between validation and dispatch; dispatch is directed to the owned control, but delivery is not independently verified. Timer callbacks and hotkeys can race near execution. The scheduler consumes at most one due event per arm, not a guarantee that a key was received. The AutoHotkey runtime and OS are trusted dependencies. This is not sandbox isolation. Full manual testing, timing edge cases and hardware/OS compatibility remain open.
