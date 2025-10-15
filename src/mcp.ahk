; MCP - Master Control Program
; A remote coding agent for AutoHotkey v2

#Requires AutoHotkey v2.0

; --- Configuration ---
COMMAND_FILE := "commands.txt"

; --- Main Loop ---
Loop {
    ProcessCommands()
    Sleep(1000) ; Check for new commands every second
}

ProcessCommands() {
    if !FileExist(COMMAND_FILE) {
        return
    }

    commands := FileRead(COMMAND_FILE)
    if (commands = "") {
        return
    }

    ; Clear the command file after reading
    FileDelete(COMMAND_FILE)

    ; Parse and execute commands
    for command in StrSplit(commands, '`n', '`r') {
        parts := StrSplit(command, ',',, 2)
        cmd := Trim(parts[1])
        param := ""
        if (parts.Length > 1) {
            param := Trim(parts[2])
        }

        ExecuteCommand(cmd, param)
    }
}

ExecuteCommand(cmd, param) {
    if (cmd = "msgbox") {
        MsgBox(param)
    } else if (cmd = "exit") {
        ExitApp()
    }
}