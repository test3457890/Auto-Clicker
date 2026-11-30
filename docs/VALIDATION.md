# Validation

This public source preview is derived from the recovered AutoHotkey project. It is not the complete original application. The original archive remains separate.

## Automated coverage
Run `tests/Schedule.Tests.ahk` using AutoHotkey v2. The tests cover same-day scheduling, rollover, invalid times, exactly-once consumption, cancellation, late expiry and duplicate arming.

## Manual Windows acceptance
1. Launch src/PulseClick.ahk. Confirm that the GUI appears and dry run is checked.
2. Open the bundled target, click Test in 5 seconds, confirm, and focus the target edit box. Verify no text changes and that dry run passes.
3. Uncheck dry run, repeat with the test box focused, and verify exactly one new line. Repeat for NumpadEnter.
4. Arm and focus another window before expiry. Verify the application stops and neither window receives input.
5. Arm, then cancel with Ctrl+Alt+C before expiry. Verify no input arrives.
6. Close the target while armed. Verify cancellation and no input.
7. Test a future local time and both same-day and next-day rollover. Check sleep/resume behavior; this preview rejects runs more than five seconds late but does not claim DST-safe scheduling.
8. Capture actual Windows screenshots of idle, armed, canceled and completed states after these tests pass.

The [live Windows capture run](https://github.com/test3457890/PulseSuite/actions/runs/46339742643) produced six PNG files in `docs/screenshots/`: the main interface, local target window, target ready, armed, canceled and successful dry-run states. The capture script checks actual window/status text and rejects low-color captures. This is partial interactive evidence from the hosted Windows runner, not complete manual acceptance or verification of real-key dispatch. No compiled installer is provided.

To reproduce locally with Windows PowerShell, run `powershell -File scripts/Capture-Screenshots.ps1 -AutoHotkey 'C:\path\to\AutoHotkey64.exe'` from the repository root. Use only the bundled local test window.
