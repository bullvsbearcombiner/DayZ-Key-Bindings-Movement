#Requires AutoHotkey v2.0
#SingleInstance Force

global teclaAtiva := ""
global correndo := false

; --- VARIÁVEIS DE CONTROLE DE ESTADO ---
global shiftPausado := false
global macroDesativado := true  ; Inicia desativado para o Shift não ligar sozinho

; --- VARIÁVEIS DO MODO DE COMBATE ---
global modoCombate := false
global modoCombateAtivo := false   ; Flag que libera o modo de combate para A e D
global direcaoCombate := ""
global modoManualFixo := false  ; Indica se o modo manual está imposto via Q/E

; ==============================================================================
; GARANTIA GLOBAL: Solta TODAS as teclas ao sair / recarregar / encerrar
; ==============================================================================
OnExit(SoltarTodasAsTeclas)

SoltarTodasAsTeclas(ExitReason, ExitCode) {
    global teclaAtiva
    teclaAtiva := ""
    SendEvent("{LShift up}{RShift up}{w up}{vk51 up}{vk45 up}{vk41 up}{vk44 up}")
    Sleep(60)
}

; ==============================================================================
; Restrição Global: Todo o script funciona APENAS com o DayZ aberto e em foco
; ==============================================================================
#HotIf WinActive("ahk_exe DayZ_x64.exe")

; ==============================================================================
; BOTÃO DIREITO: 1º clique libera o modo de combate; cliques seguintes ignoram
; ==============================================================================
~*RButton:: {
    global modoCombate, modoCombateAtivo

    if (modoCombateAtivo)
        return

    modoCombate := true
    modoCombateAtivo := true
    SetTimer(DesativarModoCombatePorInatividade, -300000)
}

; ==============================================================================
; PAUSA / SUSPENSÃO
; ==============================================================================
~Pause:: {
    SoltarTodasAsTeclas("Pause", 0)
    ResetarEstadoCompleto()
    Pause(-1)
}

^!s:: {
    SoltarTodasAsTeclas("Suspend", 0)
    ResetarEstadoCompleto()
    Suspend(-1)
}

; ==============================================================================
; DESTRAVAR TUDO (ESC E WINDOWS RESETA TUDO)
; ==============================================================================
~*Esc::
~*LWin::
~*RWin:: {
    ResetarEstadoCompleto()
}

; ==============================================================================
; TAB / SHIFT: bloqueia novamente o modo de combate e solta Q/E e LShift
; ==============================================================================
~Tab::
~LShift::
~RShift:: {
    global modoCombate, modoCombateAtivo, direcaoCombate, modoManualFixo, teclaAtiva

    SendInput("{LShift up}")

    modoCombate := false
    modoCombateAtivo := false
    modoManualFixo := false
    direcaoCombate := ""
    teclaAtiva := ""

    SendInput("{Blind}{vk51 up}{vk45 up}")
}

; ==============================================================================
; FUNÇÕES DO MODO DE COMBATE
; ==============================================================================
AtivarModoCombate(lado := "", manual := false) {
    global modoCombate, modoCombateAtivo, direcaoCombate, teclaAtiva, modoManualFixo

    if (!manual && !modoCombateAtivo)
        return

    if (teclaAtiva != "") {
        vkTecla := (teclaAtiva == "q") ? "vk51" : "vk45"
        SendInput("{Blind}{" . vkTecla . " up}")
        teclaAtiva := ""
    }

    modoCombate := true
    if (manual)
        modoManualFixo := true

    if (lado == "q" || lado == "e") {
        vkAlvo   := (lado == "q") ? "vk51" : "vk45"
        vkOposto := (lado == "q") ? "vk45" : "vk51"

        SendInput("{Blind}{" . vkOposto . " up}")
        Sleep(10)
        SendInput("{Blind}{" . vkAlvo . " down}")

        direcaoCombate := lado

    } else if (lado == "centro") {
        SendInput("{Blind}{vk51 up}{vk45 up}")
        direcaoCombate := "centro"
    }

    SetTimer(DesativarModoCombatePorInatividade, -300000)
}

DesativarModoCombatePorInatividade() {
    global modoCombate, modoCombateAtivo, direcaoCombate, modoManualFixo
    modoCombate := false
    modoCombateAtivo := false
    modoManualFixo := false
    direcaoCombate := ""
    SendInput("{Blind}{vk51 up}{vk45 up}")
}

; ==============================================================================
; HOTKEYS DE COMBATE PADRÃO (Só funcionam após o botão direito liberar)
; ==============================================================================
~*a:: {
    if (modoCombateAtivo && !modoManualFixo) {
        AtivarModoCombate("q", false)
    }
}

~*d:: {
    if (modoCombateAtivo && !modoManualFixo) {
        AtivarModoCombate("e", false)
    }
}

; ==============================================================================
; TOGGLE DO MODO COMBATE (liga/desliga manualmente via F1)
; ==============================================================================
~*F1:: {
    global modoCombateAtivo
    modoCombateAtivo := !modoCombateAtivo

    if (!modoCombateAtivo) {
        DesativarModoCombatePorInatividade()
    }
}

; ==============================================================================
; Loop de Força Bruta para a Corrida com Shift
; ==============================================================================
ManterCorridaForçada() {
    global correndo, shiftPausado, macroDesativado
    if (macroDesativado || !WinActive("ahk_exe DayZ_x64.exe")) {
        SetTimer(ManterCorridaForçada, 0)
        return
    }
    if (correndo) {
        SendInput("{w down}")
        if (!shiftPausado) {
            SendInput("{LShift down}")
        } else {
            SendInput("{LShift up}")
        }
    }
}

; ==============================================================================
; FUNÇÕES DE RESET E PARADA
; ==============================================================================
ResetarEstadoCompleto() {
    global correndo, shiftPausado, macroDesativado, modoCombate, modoCombateAtivo
    global direcaoCombate, teclaAtiva, modoManualFixo
    correndo := false
    shiftPausado := false
    macroDesativado := true
    modoCombate := false
    modoCombateAtivo := false
    modoManualFixo := false
    direcaoCombate := ""
    teclaAtiva := ""

    SetTimer(ManterCorridaForçada, 0)
    SetTimer(DesativarModoCombatePorInatividade, 0)

    SendInput("{Blind}{LShift up}{RShift up}{w up}{vk51 up}{vk45 up}{vk41 up}{vk44 up}")
}

PararCorrida() {
    global correndo, shiftPausado, macroDesativado
    correndo := false
    shiftPausado := false
    macroDesativado := true
    SetTimer(ManterCorridaForçada, 0)
    SendInput("{LShift up}{w up}")
}

; ==============================================================================
; INTERRUPTORES
; ==============================================================================
~NumpadSub::
~-::
~vkBD:: {
    ResetarEstadoCompleto()
}

~NumpadAdd::
~+:: {
    global correndo, shiftPausado, macroDesativado
    macroDesativado := false
    correndo := true
    shiftPausado := false
    SetTimer(ManterCorridaForçada, 50)
}

~*s:: {
    PararCorrida()
}

~w:: {
    return
}

; ==============================================================================
; CONTROLE MANUAL E ALTERNÂNCIA (Q e E acionam o modo fixo manual)
; ==============================================================================
$*q:: {
    global teclaAtiva, modoCombate, modoCombateAtivo, direcaoCombate, modoManualFixo

    if (modoManualFixo) {
        if (direcaoCombate == "q") {
            SendInput("{Blind}{vk51 up}")
            direcaoCombate := "centro"
            SetTimer(DesativarModoCombatePorInatividade, -300000)
        } else {
            AtivarModoCombate("q", true)
        }
        return
    }

    AtivarModoCombate("q", true)
}

$*e:: {
    global teclaAtiva, modoCombate, modoCombateAtivo, direcaoCombate, modoManualFixo

    if (modoManualFixo) {
        if (direcaoCombate == "e") {
            SendInput("{Blind}{vk45 up}")
            direcaoCombate := "centro"
            SetTimer(DesativarModoCombatePorInatividade, -300000)
        } else {
            AtivarModoCombate("e", true)
        }
        return
    }

    AtivarModoCombate("e", true)
}

#HotIf