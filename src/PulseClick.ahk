#Requires AutoHotkey v2.0
#SingleInstance Ignore
#Warn
#Include Schedule.ahk

; Public source preview adapted from the recovered PulseClick one-shot
; screen. No arbitrary application targets or unattended approvals.
global job := OneShot()
global captured := 0
global chosenKey := "{Enter}"
global dryRun := true
global actions := 0
global testWindow := Gui("+Resize", "PulseSuite - Local test target")
testWindow.SetFont("s10", "Segoe UI")
testWindow.AddText("w400", "Harmless local input test. Keep this text box focused.")
global testEdit := testWindow.AddEdit("w400 r6 WantReturn", "Test input")
testWindow.OnEvent("Close", CloseTarget)

global app := Gui("+AlwaysOnTop", "PulseSuite | PulseClick")
app.SetFont("s10", "Segoe UI")
app.MarginX := 20
app.MarginY := 18
app.SetFont("s12 w600")
app.AddText("w480", "PulseClick | One-shot schedule")
app.SetFont("s9 w400")
app.AddText("xm y+4 w480", "Send one Enter key to the bundled local test window.")
app.AddText("xm y+14 w480 h1 0x10")
app.SetFont("s9 w600")
app.AddText("xm y+14 w230", "LOCAL TIME (HH:mm)")
app.AddText("x+20 w230", "KEY TO PRESS")
app.SetFont("s10 w400")
global timeEdit := app.AddEdit("xm y+4 w230", FormatTime(DateAdd(A_Now, 1, "Minutes"), "HH:mm"))
global keyChoice := app.AddDropDownList("x+20 w230 Choose1", ["Enter", "NumpadEnter"])
global dryRunBox := app.AddCheckBox("xm y+14 Checked", "Dry run (no input is sent)")
app.AddGroupBox("xm y+16 w480 h76 section", "CAPTURED TARGET")
global targetText := app.AddText("xs+12 ys+24 w456 h38", "No target. Open the bundled local test window.")
global captureBtn := app.AddButton("xm y+20 w153", "Open test target")
global armBtn := app.AddButton("x+10 w153 Disabled", "Arm schedule")
global cancelBtn := app.AddButton("x+10 w153 Disabled", "Cancel")
global testBtn := app.AddButton("xm y+12 w153 Disabled", "Test in 5 seconds")
app.AddGroupBox("xm y+16 w480 h92 section", "STATUS")
global statusText := app.AddText("xs+12 ys+24 w456 h58", "Ready. Dry run is enabled by default.")
app.AddGroupBox("xm y+16 w480 h66 section", "SAFETY")
app.AddText("xs+12 ys+24 w456 h36", "One action only. No external targets. Stops if focus changes.")
app.AddText("xm y+16 w480", "Ctrl+Alt+C cancels | Ctrl+Alt+Q quits")
captureBtn.OnEvent("Click", CaptureTarget)
armBtn.OnEvent("Click", ArmClick)
cancelBtn.OnEvent("Click", CancelSchedule)
testBtn.OnEvent("Click", (*) => ArmClick(, , true))
app.OnEvent("Close", (*) => ExitApp())
Hotkey("^!c", CancelSchedule)
Hotkey("^!q", (*) => ExitApp())
app.Show("AutoSize")

CaptureTarget(*) {
    global captured, testWindow, testEdit, targetText, job
    if job.Armed
        return
    testWindow.Show("AutoSize x20 y20")
    testEdit.Focus()
    captured := testWindow.Hwnd
    targetText.Value := "Bundled test window only. Return here to arm."
    SetControlsWhileArmed(false)
    SetStatus("Target ready. Configure and arm a single action.")
}

CloseTarget(*) {
    global captured, targetText, testWindow
    CancelSchedule()
    captured := 0
    testWindow.Hide()
    targetText.Value := "No target. Open the bundled local test window."
    SetControlsWhileArmed(false)
    return true
}

ArmClick(ctrl := "", info := "", quick := false) {
    global captured, testWindow, job, timeEdit, keyChoice, dryRunBox, chosenKey, dryRun
    if job.Armed || !captured || captured != testWindow.Hwnd
        return
    try {
        due := quick ? DateAdd(A_Now, 5, "Seconds") : GetNextScheduleTime(A_Now, Trim(timeEdit.Value))
    } catch as err {
        SetStatus(err.Message)
        return
    }
    chosenKey := keyChoice.Text = "NumpadEnter" ? "{NumpadEnter}" : "{Enter}"
    dryRun := dryRunBox.Value = 1
    if MsgBox("Arm one " (dryRun ? "dry-run" : "real") " action in the bundled test window? Keep its text box focused.", "Confirm schedule", "YesNo Default2") != "Yes"
        return
    if quick
        due := DateAdd(A_Now, 5, "Seconds")
    else if due <= A_Now {
        SetStatus("Scheduled time passed during confirmation. Arm again.")
        return
    }
    job.Arm(due)
    SetControlsWhileArmed(true)
    SetStatus("Armed for " FormatTime(due, "yyyy-MM-dd HH:mm:ss") ". Focus the local test text box.")
    SetTimer(CheckSchedule, 100)
}

CancelSchedule(*) {
    global job
    job.Cancel()
    SetTimer(CheckSchedule, 0)
    SetControlsWhileArmed(false)
    SetStatus("Canceled. No pending action.")
}

CheckSchedule() {
    global job
    Critical "On"
    state := job.Poll(A_Now)
    if state = "waiting"
        return
    SetTimer(CheckSchedule, 0)
    if state = "expired"
        SetStatus("Expired after clock change or delay. No input sent.")
    else
        RunOneShotAction()
    SetControlsWhileArmed(false)
}

RunOneShotAction() {
    global captured, testWindow, testEdit, dryRun, chosenKey, actions
    try {
        if !captured || captured != testWindow.Hwnd || !WinActive("ahk_id " captured)
            throw Error("Target not active.")
        if WinGetPID("ahk_id " captured) != DllCall("GetCurrentProcessId", "UInt")
            throw Error("Target process changed.")
        if ControlGetFocus("ahk_id " captured) != testEdit.Hwnd
            throw Error("Test text box not focused.")
        if dryRun {
            SetStatus("Dry run passed. No input sent.")
            return
        }
        ; Direct only to the owned control, never to the global input stream.
        ControlSend(chosenKey, testEdit.Hwnd, "ahk_id " captured)
        actions += 1
        SetStatus("One key dispatched to test control. Session actions: " actions)
    } catch as err {
        SetStatus("Stopped: " err.Message)
    }
}

SetControlsWhileArmed(armed) {
    global captureBtn, armBtn, cancelBtn, testBtn, timeEdit, keyChoice, dryRunBox, captured
    captureBtn.Enabled := !armed
    timeEdit.Enabled := !armed
    keyChoice.Enabled := !armed
    dryRunBox.Enabled := !armed
    cancelBtn.Enabled := armed
    armBtn.Enabled := !armed && captured != 0
    testBtn.Enabled := !armed && captured != 0
}

SetStatus(message) {
    global statusText
    statusText.Value := message
}
