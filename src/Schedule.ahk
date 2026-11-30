#Requires AutoHotkey v2.0

; Adapted from GetNextScheduleTime in the recovered PulseClick.ahk.
; Public preview uses one-shot local schedules only.
GetNextScheduleTime(baseTime, scheduleTime) {
    if !RegExMatch(scheduleTime, "^(?:[01]\d|2[0-3]):[0-5]\d$")
        throw ValueError("Use HH:mm in 24-hour format.")
    hhmm := StrReplace(scheduleTime, ":")
    todayTarget := FormatTime(baseTime, "yyyyMMdd") hhmm "00"
    return todayTarget <= baseTime ? DateAdd(todayTarget, 1, "Days") : todayTarget
}

; Consume a schedule at most once, even if a timer fires again.
class OneShot {
    Armed := false
    Due := ""
    Arm(due) {
        if this.Armed
            throw Error("Cancel the existing schedule first.")
        this.Due := due
        this.Armed := true
    }
    Cancel() {
        this.Armed := false
        this.Due := ""
    }
    Poll(now) {
        if !this.Armed || now < this.Due
            return "waiting"
        late := DateDiff(now, this.Due, "Seconds")
        this.Cancel()
        return late > 5 ? "expired" : "ready"
    }
}
