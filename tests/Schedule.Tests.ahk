#Requires AutoHotkey v2.0
#Include ../src/Schedule.ahk
#ErrorStdOut
AssertEqual(actual, expected) {
    if actual != expected
        throw Error("Expected " expected ", got " actual)
}
try {
    AssertEqual(GetNextScheduleTime("20261129180000", "18:01"), "20261129180100")
    AssertEqual(GetNextScheduleTime("20261129180000", "18:00"), "20261130180000")
    AssertEqual(GetNextScheduleTime("20261231235959", "00:00"), "20270101000000")
    invalid := false
    try GetNextScheduleTime("20261129180000", "25:00")
    catch ValueError
        invalid := true
    AssertEqual(invalid, true)
    s := OneShot()
    s.Arm("20261129180100")
    AssertEqual(s.Poll("20261129180059"), "waiting")
    AssertEqual(s.Poll("20261129180100"), "ready")
    AssertEqual(s.Poll("20261129180101"), "waiting")
    s.Arm("20261129180100")
    s.Cancel()
    AssertEqual(s.Poll("20261129180100"), "waiting")
    s.Arm("20261129180100")
    AssertEqual(s.Poll("20261129180106"), "expired")
    AssertEqual(s.Armed, false)
    s.Arm("20261129180100")
    duplicate := false
    try s.Arm("20261129180200")
    catch Error
        duplicate := true
    AssertEqual(duplicate, true)
    FileAppend("Schedule tests passed (11 assertions).\n", "*")
    ExitApp(0)
} catch as err {
    FileAppend(err.Message "\n", "**")
    ExitApp(1)
}
