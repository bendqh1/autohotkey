; Launch LibreWolf in a separate window
Run '"C:\Program Files\LibreWolf\librewolf.exe" --new-window'

; Wait until a LibreWolf window exists
WinWait "ahk_exe librewolf.exe"

; Wait until the window becomes active
WinWaitActive "ahk_exe librewolf.exe"

; Retry maximization until successful (maximum 1 second)
Loop 10 {
    WinMaximize "A"

    ; Check whether the active window is maximized
    if (WinGetMinMax("A") = 1)
        break

    Sleep 100
}
