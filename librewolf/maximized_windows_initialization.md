Use this script to ensure that LibreWolf windows would always start maximized.

```ahk
#Requires AutoHotkey v2.0

; Locally store the window handles (HWNDs) of windows that have already been processed.
; This prevents the same window from being maximized repeatedly.
processed := Map()

; Check for new LibreWolf windows every 200 milliseconds.
SetTimer CheckLibreWolf, 200

CheckLibreWolf() {
    global processed

    ; Get a list of all currently open LibreWolf windows.
    for hwnd in WinGetList("ahk_exe librewolf.exe") {

        ; Skip windows that have already been processed.
        if processed.Has(hwnd)
            continue

        ; Retrieve the window's style flags.
        style := WinGetStyle(hwnd)

        ; Skip popup windows and tool windows:
        ; 0x80000000 = WS_POPUP
        ; 0x80       = WS_EX_TOOLWINDOW
        if (style & 0x80000000) || (style & 0x80)
            continue

        ; Mark this window as processed so it won't be handled again.
        processed[hwnd] := true

        ; Maximize the newly detected LibreWolf window.
        WinMaximize(hwnd)
    }

    ; Clean up the processed map by removing windows that no longer exist.
    ; Clone() creates a copy so entries can safely be deleted during iteration.
    for hwnd in processed.Clone() {
        if !WinExist("ahk_id " hwnd)
            processed.Delete(hwnd)
    }
}
```
