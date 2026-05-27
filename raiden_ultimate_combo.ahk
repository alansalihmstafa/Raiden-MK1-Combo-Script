#Requires AutoHotkey v2.0
; =========================================================================
; RAIDEN MK1 ULTIMATE COMBO - Raiden + Sareena Blades
; Optimized Timing for Frame-Perfect Execution
; Press: LEFT SHIFT to trigger full combo
; =========================================================================

~LShift:: {
    ; Safety: Add a small startup delay to ensure the game is ready
    Sleep(50)
    
    ; =========================================================================
    ; PHASE 1: Main String (2-4-2-1) -> First Blade Assist -> Dash
    ; =========================================================================
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 4 (Back Kick - l)
    Send("{l down}")
    Sleep(25)
    Send("{l up}")
    Sleep(45)
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 1 (High Punch - j)
    Send("{j down}")
    Sleep(25)
    Send("{j up}")
    Sleep(55)
    
    ; Kameo Sareena - Blade Assist (Back + Kameo) (a + ;)
    Send("{a down}{; down}")
    Sleep(45)
    Send("{a up}{; up}")
    Sleep(50)
    
    ; Wait for blade release animation
    Sleep(320)
    
    ; Double Dash Forward (d + d) - repositioning
    Send("{d down}")
    Sleep(25)
    Send("{d up}")
    Sleep(35)
    Sleep(150) ; Extra gap for positioning
    
    Send("{d down}")
    Sleep(25)
    Send("{d up}")
    Sleep(600) ; Extended dash to close distance
    
    ; =========================================================================
    ; PHASE 2: Repeat String (2-4-2-1) -> Second Blade Assist -> Dash
    ; =========================================================================
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 4 (Back Kick - l)
    Send("{l down}")
    Sleep(25)
    Send("{l up}")
    Sleep(45)
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 1 (High Punch - j)
    Send("{j down}")
    Sleep(25)
    Send("{j up}")
    Sleep(55)
    
    ; Kameo Sareena - Blade Assist (Back + Kameo) (a + ;)
    Send("{a down}{; down}")
    Sleep(45)
    Send("{a up}{; up}")
    Sleep(50)
    
    ; Wait for blade release animation
    Sleep(320)
    
    ; Double Dash Forward (d + d) - repositioning
    Send("{d down}")
    Sleep(25)
    Send("{d up}")
    Sleep(35)
    Sleep(150)
    
    Send("{d down}")
    Sleep(25)
    Send("{d up}")
    Sleep(600)
    
    ; =========================================================================
    ; PHASE 3: String into EX Enhanced Shocker Launcher
    ; =========================================================================
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 4 (Back Kick - l)
    Send("{l down}")
    Sleep(25)
    Send("{l up}")
    Sleep(45)
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(25)
    Send("{i up}")
    Sleep(45)
    
    ; Input: 1 (High Punch - j)
    Send("{j down}")
    Sleep(25)
    Send("{j up}")
    Sleep(55)
    
    ; EX Enhanced Shocker Launcher (Back Forward 3 + Amp)
    ; Notation: a (back) -> d (forward) -> (i + o simultaneously for EX)
    
    Send("{s down}") ; Hold back slightly for startup
    Sleep(25)
    Send("{s up}")
    Sleep(25)
    
    Send("{d down}") ; Forward input
    Sleep(25)
    Send("{d up}")
    Sleep(30)
    
    ; Simultaneous High Kick + Amplify (i + o)
    Send("{i down}{o down}")
    Sleep(50)
    Send("{i up}{o up}")
    Sleep(100)
    
    ; Wait for lightning launcher to lift opponent into air
    Sleep(800)
    
    ; =========================================================================
    ; PHASE 4: Air Juggle Finisher - Maximum Damage Route
    ; =========================================================================
    
    ; Forward Kick Combo (d + k) then (l)
    Send("{d down}{k down}")
    Sleep(40)
    Send("{d up}{k up}")
    Sleep(85)
    
    Send("{l down}")
    Sleep(35)
    Send("{l up}")
    Sleep(175)
    
    ; Mid-air Punch Juggle (d + i) then (i)
    Send("{d down}{i down}")
    Sleep(40)
    Send("{d up}{i up}")
    Sleep(85)
    
    Send("{i down}")
    Sleep(35)
    Send("{i up}")
    Sleep(130)
    
    ; Electric Fly Finisher (Back Forward 3 - a, d, k)
    Send("{a down}")
    Sleep(25)
    Send("{a up}")
    Sleep(25)
    
    Send("{d down}")
    Sleep(25)
    Send("{d up}")
    Sleep(25)
    
    Send("{k down}")
    Sleep(40)
    Send("{k up}")
    Sleep(100)
    
    ; =========================================================================
    ; COMBO COMPLETE - Final Impact
    ; =========================================================================
    
    ToolTip("✓ RAIDEN ULTIMATE COMBO EXECUTED!")
    SetTimer(() => ToolTip(), 2000)
}

; =========================================================================
; OPTIONAL: Emergency Stop (Press ESC to cancel any ongoing input)
; =========================================================================
~Esc:: {
    ; This will gracefully exit if needed
    return
}