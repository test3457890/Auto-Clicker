# Troubleshooting

| Symptom | Likely explanation and safe response |
| --- | --- |
| Script will not launch | Confirm AutoHotkey v2 is installed and the src files remain together. Use the official runtime rather than running an unknown executable. |
| Arm and Test buttons disabled | Open the bundled test target first. If already armed, cancel before editing settings. |
| Invalid time message | Enter a 24-hour HH:mm value, such as 09:05. |
| Scheduled date is tomorrow | The entered minute has started or passed today. Cancel and choose a future time, or use the five-second test. |
| Confirmation appeared but nothing happened | Selecting No does not arm. Check the status and repeat only if intended. |
| Target not active or test text box not focused | At dispatch time, the bundled window and its edit control must have focus. Re-arm after restoring focus. |
| Dry run passed but text is unchanged | This is expected. Dry run sends no input. |
| Dispatched status but no visible newline | Dispatch status is not delivery confirmation. Record the key selection and observed test-window result for manual acceptance. |
| Schedule expired | The timer was more than five seconds late. Cancel or re-arm after checking the local clock and sleep/resume state. |
| Cancel did not undo a key | Cancellation cannot undo a completed dispatch. Quit if further testing is not desired. |
| Second copy does not open | The source uses single-instance ignore behavior. Close the running copy before reopening. |
| Capture script times out or produces a blank image | Use an interactive Windows desktop, check the expected window status and rerun. Do not replace real screenshots with mockups. |

## Reporting a problem

Include the repository commit, Windows version, AutoHotkey version, expected versus observed result, and reproducible steps using only the bundled test window. Use synthetic sample text. Remove account names, private paths and unrelated screen content from logs or screenshots. Report sensitive security issues as described in [SECURITY.md](../SECURITY.md).
