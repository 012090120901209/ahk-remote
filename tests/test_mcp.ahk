#Requires AutoHotkey v2.0

; --- Test Script for MCP ---

; Write commands to the command file
FileAppend("msgbox,Hello from test script", "commands.txt")
FileAppend("`nexit", "commands.txt")

; The MCP script should be running separately
; This script just prepares the commands.
MsgBox("Test commands written to commands.txt")