#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent
SetKeyDelay 35, 35

; Assistente de caminhada para uso offline. Depois de iniciado, o circuito
; continua mesmo quando a janela do jogo perde o foco.
global BotRunning := false
global Phase := 1
global ActionEndsAt := 0
global NextCameraAt := 0
global NextJumpAt := 0
global NextEnterAt := 0
global NextUseAt := 0
global KeysApplied := false
global GameHwnd := 0

F8::ToggleBot()
F9::StopBot()
F7::UseActionNow()
F11::ReloadAndResume()
F10::ExitApp()

; Recarrega somente o assistente. O GTA continua aberto.
ReloadAndResume(*) {
    global BotRunning
    wasRunning := BotRunning
    if wasRunning
        ReleaseKeys()

    if wasRunning {
        ; O parametro permite que a nova instancia retome a caminhada.
        Run '"' A_AhkPath '" "' A_ScriptFullPath '" /resume', , "Hide"
        ExitApp
    }
    Reload()
}

HasResumeArg() {
    for arg in A_Args {
        if StrLower(arg) = "/resume"
            return true
    }
    return false
}

ResumeAfterReload(*) {
    if IsGameActive()
        StartBot()
    else
        TrayTip "Autowalk", "Assistente recarregado. Ative o GTA e pressione F8.", 3
}

if HasResumeArg()
    SetTimer ResumeAfterReload, -600

ToggleBot() {
    global BotRunning
    if BotRunning
        StopBot()
    else
        StartBot()
}

StartBot() {
    global BotRunning, Phase, ActionEndsAt, NextCameraAt, NextJumpAt, NextEnterAt, NextUseAt, KeysApplied, GameHwnd
    if !IsGameActive() {
        TrayTip "Autowalk", "Abra o GTA offline e deixe a janela ativa antes de iniciar.", 3
        return
    }
    GameHwnd := WinExist("A")
    if !GameHwnd {
        TrayTip "Autowalk", "Nao consegui identificar a janela do jogo.", 3
        return
    }
    BotRunning := true
    Phase := 1
    ActionEndsAt := A_TickCount + PhaseDuration(Phase)
    NextCameraAt := A_TickCount + Random(3500, 8000)
    NextJumpAt := A_TickCount + Random(18000, 32000)
    NextEnterAt := A_TickCount + Random(30000, 55000)
    NextUseAt := A_TickCount + Random(45000, 75000)
    KeysApplied := false
    ApplyPhase()
    SetTimer WalkTick, 250
    TrayTip "Autowalk", "Ativo somente na janela do jogo. F9 para parar.", 2
}

StopBot(*) {
    global BotRunning, KeysApplied
    BotRunning := false
    SetTimer WalkTick, 0
    ReleaseKeys()
    KeysApplied := false
    TrayTip "Autowalk", "Parado.", 2
}

WalkTick() {
    global BotRunning, Phase, ActionEndsAt, NextCameraAt, NextJumpAt, NextEnterAt, NextUseAt, KeysApplied
    if !BotRunning
        return
    if !FocusGame()
        return
    now := A_TickCount
    if now >= ActionEndsAt {
        Phase := Mod(Phase, 9) + 1
        ActionEndsAt := now + PhaseDuration(Phase)
        KeysApplied := false
    }

    if !KeysApplied
        ApplyPhase()

    ; Pequenos movimentos de camera sem deixar a tecla presa.
    if now >= NextCameraAt {
        key := SubStr("ijkl", Random(1, 4), 1)
        SendGame "{" key " down}"
        Sleep Random(120, 350)
        SendGame "{" key " up}"
        NextCameraAt := A_TickCount + Random(3500, 9000)
    }

    ; Pulo ocasional para evitar ficar travado em pequenas irregularidades.
    if now >= NextJumpAt {
        SendGame "{Space down}"
        Sleep Random(90, 180)
        SendGame "{Space up}"
        NextJumpAt := A_TickCount + Random(18000, 32000)
    }

    ; Enter ocasional, conforme o mapeamento do jogo (sem deixar pressionado).
    if now >= NextEnterAt {
        SendGame "{Enter down}"
        Sleep Random(90, 180)
        SendGame "{Enter up}"
        NextEnterAt := A_TickCount + Random(30000, 55000)
    }

    ; Tenta a acao contextual exibida pelo jogo (tecla R) de tempos em tempos.
    ; O toque e curto e nao deixa a tecla presa quando nao ha um prompt.
    if now >= NextUseAt {
        UseActionNow()
        NextUseAt := A_TickCount + Random(45000, 75000)
    }
}

UseActionNow(*) {
    global GameHwnd
    if !GameHwnd || !WinExist("ahk_id " GameHwnd)
        return
    if !FocusGame()
        return
    SendGame "{r down}"
    Sleep Random(90, 180)
    SendGame "{r up}"
}

PhaseDuration(phase) {
    switch phase {
        case 1, 3: return Random(6500, 7800) ; frente
        case 2, 4, 6, 8: return Random(1900, 2500) ; diagonais/laterais
        case 5, 7: return Random(4500, 5600) ; ré
        case 9: return Random(1400, 2200) ; parada
    }
    return 5000
}

ApplyPhase() {
    global Phase, KeysApplied
    ReleaseKeys()
    switch Phase {
        case 1, 3: SendGame "{w down}"       ; frente
        case 2: SendGame "{w down}{d down}"  ; frente-direita
        case 4: SendGame "{w down}{a down}"  ; frente-esquerda
        case 5, 7: SendGame "{s down}"        ; ré
        case 6: SendGame "{s down}{a down}"  ; ré-esquerda
        case 8: SendGame "{s down}{d down}"  ; ré-direita
        case 9: ; parada, nenhuma tecla de movimento
    }
    KeysApplied := true
}

ReleaseKeys() {
    SendGame "{w up}{s up}{a up}{d up}{i up}{j up}{k up}{l up}{Space up}{Enter up}{r up}{Shift up}"
}

SendGame(keys) {
    global GameHwnd
    if !GameHwnd || !WinExist("ahk_id " GameHwnd)
        return false
    try {
        ; O jogo ignora mensagens em segundo plano; mantenha somente o jogo ativo.
        if !FocusGame()
            return false
        SendEvent keys
        return true
    } catch {
        return false
    }
}

FocusGame() {
    global GameHwnd
    if !GameHwnd || !WinExist("ahk_id " GameHwnd)
        return false
    if !WinActive("ahk_id " GameHwnd) {
        try {
            WinRestore "ahk_id " GameHwnd
            WinActivate "ahk_id " GameHwnd
            WinWaitActive "ahk_id " GameHwnd, , 1
        } catch {
            return false
        }
    }
    return WinActive("ahk_id " GameHwnd) != 0
}

IsGameActive() {
    return WinActive("ahk_exe GTA5.exe")
        || WinActive("ahk_exe PlayGTAV.exe")
        || WinActive("ahk_exe FiveM_b3258_GTAProcess.exe")
        || WinActive("ahk_exe FiveM_GTAProcess.exe")
        || WinActive("ahk_exe magnosmax.exe")
        || WinActive("MagnosMax")
}

OnExit StopBot
