#Requires AutoHotkey v2.0
#SingleInstance Force

; ===== Pixel Zoom + Coordinate Inspector =====
; Hold F2 to show a magnified view near the cursor with live RGB + coords.
; Press Esc to exit the script.

zoomFactor := 16         ; magnification level
captureSize := 21        ; must be ODD so the cursor's pixel lands exactly on a center cell
guiSize := captureSize * zoomFactor

myGui := Gui("+AlwaysOnTop -Caption +ToolWindow", "PixelZoom")
myGui.BackColor := "1e1e1e"
picCtrl := myGui.AddPicture("x0 y0 w" guiSize " h" guiSize)
txtCtrl := myGui.AddText("x0 y" guiSize " w" guiSize " h40 Center cWhite BackgroundBlack", "")

active := false
origMouseSpeed := 0
slowMouseSpeed := 3   ; 1-20, lower = slower cursor (Windows default is 10)

F2::
{
    global active, origMouseSpeed, slowMouseSpeed
    active := !active
    if (active)
    {
        ; save current speed, then slow it down
        DllCall("SystemParametersInfo", "UInt", 0x0070, "UInt", 0, "Int*", &origMouseSpeed, "UInt", 0) ; SPI_GETMOUSESPEED
        DllCall("SystemParametersInfo", "UInt", 0x0071, "UInt", 0, "Ptr", slowMouseSpeed, "UInt", 0)    ; SPI_SETMOUSESPEED
        SetTimer(UpdateZoom, 40)
    }
    else
    {
        SetTimer(UpdateZoom, 0)
        DllCall("SystemParametersInfo", "UInt", 0x0071, "UInt", 0, "Ptr", origMouseSpeed, "UInt", 0)
        myGui.Hide()
    }
}

UpdateZoom()
{
    global captureSize, zoomFactor, guiSize, myGui, picCtrl, txtCtrl

    MouseGetPos(&mx, &my)

    ; Grab a small region around the cursor via GDI and stretch it
    hdcScreen := DllCall("GetDC", "Ptr", 0, "Ptr")
    hdcMem := DllCall("CreateCompatibleDC", "Ptr", hdcScreen, "Ptr")
    hBitmap := DllCall("CreateCompatibleBitmap", "Ptr", hdcScreen, "Int", guiSize, "Int", guiSize, "Ptr")
    DllCall("SelectObject", "Ptr", hdcMem, "Ptr", hBitmap)

    half := captureSize // 2
    DllCall("SetStretchBltMode", "Ptr", hdcMem, "Int", 4) ; HALFTONE-ish, but we want blocky, so COLORONCOLOR:
    DllCall("SetStretchBltMode", "Ptr", hdcMem, "Int", 1)
    DllCall("StretchBlt"
        , "Ptr", hdcMem, "Int", 0, "Int", 0, "Int", guiSize, "Int", guiSize
        , "Ptr", hdcScreen, "Int", mx - half, "Int", my - half, "Int", captureSize, "Int", captureSize
        , "UInt", 0x00CC0020) ; SRCCOPY

    ; Draw crosshair around the exact center pixel cell (index = half, spans one zoomFactor block)
    hPen := DllCall("CreatePen", "Int", 0, "Int", 2, "UInt", 0x0000FF, "Ptr")
    hOldPen := DllCall("SelectObject", "Ptr", hdcMem, "Ptr", hPen)
    cellX := half * zoomFactor
    DllCall("Rectangle", "Ptr", hdcMem
        , "Int", cellX, "Int", cellX
        , "Int", cellX + zoomFactor, "Int", cellX + zoomFactor)
    DllCall("SelectObject", "Ptr", hdcMem, "Ptr", hOldPen)
    DllCall("DeleteObject", "Ptr", hPen)

    ; Set the bitmap onto the picture control
    picCtrl.Value := "HBITMAP:" hBitmap

    ; Get pixel color at cursor
    color := PixelGetColor(mx, my, "RGB")
    colorHex := SubStr(color, 3) ; strip leading "0x"
    r := "0x" SubStr(colorHex, 1, 2)
    g := "0x" SubStr(colorHex, 3, 2)
    b := "0x" SubStr(colorHex, 5, 2)
    r += 0, g += 0, b += 0 ; convert hex strings to ints

    txtCtrl.Value := "(" mx ", " my ")  #" colorHex
    txtCtrl.SetFont("c" colorHex)

    winY := my - guiSize - 40 - 20
    if (winY < 0)
        winY := my + 20  ; fallback below cursor if too close to top of screen

    myGui.Show("x" (mx - guiSize // 2) " y" winY " w" guiSize " h" (guiSize + 40) " NoActivate")

    DllCall("DeleteDC", "Ptr", hdcMem)
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcScreen)
    DllCall("DeleteObject", "Ptr", hBitmap)
}

Esc::
{
    global active, origMouseSpeed
    if (active)
        DllCall("SystemParametersInfo", "UInt", 0x0071, "UInt", 0, "Ptr", origMouseSpeed, "UInt", 0)
    ExitApp()
}
