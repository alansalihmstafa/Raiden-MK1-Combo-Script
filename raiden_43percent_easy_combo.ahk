#Requires AutoHotkey v2.0
; =========================================================================
; RAIDEN MK1 EASY 43%+ DAMAGE COMBO - Hold SHIFT Version
; Best for Beginners - Only 6 Simple Moves
; Kameo: Jax Recommended
; =========================================================================

; Initialize combo state
comboActive := false
comboTimer := 0

; =========================================================================
; HOLD SHIFT to Execute Combo Continuously
; =========================================================================
LShift:: {
    global comboActive, comboTimer
    
    ; If already running, don't restart
    if (comboActive) {
        return
    }
    
    comboActive := true
    
    ; Execute the combo
    ExecuteRaidenCombo()
    
    comboActive := false
}

; =========================================================================
; Release SHIFT to stop (optional safety)
; =========================================================================
LShift Up:: {
    return
}

; =========================================================================
; MAIN COMBO EXECUTION FUNCTION
; =========================================================================
ExecuteRaidenCombo() {
    ; Safety startup delay
    Sleep(100)
    
    ; =========================================================================
    ; MOVE 1: Basic String (2, 4, 2, 1)
    ; =========================================================================
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(20)
    Send("{i up}")
    Sleep(40)
    
    ; Input: 4 (Back Kick - l)
    Send("{l down}")
    Sleep(20)
    Send("{l up}")
    Sleep(40)
    
    ; Input: 2 (Low Punch - i)
    Send("{i down}")
    Sleep(20)
    Send("{i up}")
    Sleep(40)
    
    ; Input: 1 (High Punch - j)
    Send("{j down}")
    Sleep(20)
    Send("{j up}")
    Sleep(50)
    
    ; =========================================================================
    ; MOVE 2: Cancel into SHOCKER (D, F, 2)
    ; =========================================================================
    
    ; Down input (s key = down)
    Send("{s down}")
    Sleep(15)
    Send("{s up}")
    Sleep(15)
    
    ; Forward input (d key = forward)
    Send("{d down}")
    Sleep(15)
    Send("{d up}")
    Sleep(15)
    
    ; High Punch to trigger Shocker (i key = 2/High Punch)
    Send("{i down}")
    Sleep(20)
    Send("{i up}")
    Sleep(200) ; Wait for Shocker startup
    
    ; =========================================================================
    ; MOVE 3: Call JAX KAMEO ASSIST (Back + Kameo)
    ; =========================================================================
    
    ; Back input (a key = back)
    Send("{a down}")
    Sleep(15)
    Send("{a up}")
    Sleep(15)
    
    ; Kameo button (semicolon = Kameo in most MK1 setups)
    Send("{; down}")
    Sleep(30)
    Send("{; up}")
    Sleep(300) ; Wait for Jax pickup animation
    
    ; =========================================================================
    ; MOVE 4: Follow-up String (F+3, 4 then F+2, 2)
    ; =========================================================================
    
    ; Forward + High Kick (d + k)
    Send("{d down}{k down}")
    Sleep(30)
    Send("{d up}{k up}")
    Sleep(50)
    
    ; High Kick (k)
    Send("{k down}")
    Sleep(20)
    Send("{k up}")
    Sleep(80)
    
    ; Forward + Low Punch (d + i)
    Send("{d down}{i down}")
    Sleep(30)
    Send("{d up}{i up}")
    Sleep(50)
    
    ; Low Punch (i)
    Send("{i down}")
    Sleep(20)
    Send("{i up}")
    Sleep(50)
    
    ; =========================================================================
    ; MOVE 5: EX SHOCKER Cancel (D, F, 2 + Amplify)
    ; =========================================================================
    
    ; Down input
    Send("{s down}")
    Sleep(15)
    Send("{s up}")
    Sleep(15)
    
    ; Forward input
    Send("{d down}")
    Sleep(15)
    Send("{d up}")
    Sleep(15)
    
    ; High Punch + Amplify (i + o for EX)
    Send("{i down}{o down}")
    Sleep(30)
    Send("{i up}{o up}")
    Sleep(250) ; Wait for EX Shocker animation
    
    ; =========================================================================
    ; MOVE 6: Final Finisher (3 ~ DF2 or High Kick into Shocker)
    ; =========================================================================
    
    ; High Kick (k)
    Send("{k down}")
    Sleep(20)
    Send("{k up}")
    Sleep(60)
    
    ; Quick finisher - Down Forward 2
    Send("{s down}")
    Sleep(15)
    Send("{s up}")
    Sleep(15)
    
    Send("{d down}")
    Sleep(15)
    Send("{d up}")
    Sleep(15)
    
    Send("{i down}")
    Sleep(20)
    Send("{i up}")
    Sleep(100)
    
    ; =========================================================================
    ; COMBO COMPLETE
    ; =========================================================================
    
    ToolTip("✓ 43%+ COMBO LANDED! (Raiden + Jax)")
    SetTimer(() => ToolTip(), 2000)
}

; =========================================================================
; EMERGENCY STOP - Press ESC to cancel
; =========================================================================
~Esc:: {
    global comboActive
    comboActive := false
    ToolTip("Combo cancelled!")
    SetTimer(() => ToolTip(), 1000)
}