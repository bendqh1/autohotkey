Use this script to ensure that LibreWolf windows would always start maximized.

```ahk
#Requires AutoHotkey v2.0
#SingleInstance Force

processed := Map()

SetTimer CheckLibreWolf, 200

CheckLibreWolf() {
    global processed

    for hwnd in WinGetList("ahk_exe librewolf.exe") {

        if processed.Has(hwnd)
            continue

        ; Skip popup and tool windows
        style := WinGetStyle(hwnd)
        if (style & 0x80000000) || (style & 0x80)
            continue

        processed[hwnd] := true

        WinMaximize(hwnd)
    }

    ; Remove windows that no longer exist
    for hwnd in processed.Clone() {
        if !WinExist("ahk_id " hwnd)
            processed.Delete(hwnd)
    }
}
```
