# MCP - Master Control Program

A remote coding agent for AutoHotkey v2.

## Description

MCP is a simple agent that can be controlled remotely by writing commands to a `commands.txt` file. The agent reads the file, executes the commands, and then deletes the file.

## Features

*   **Remote Control:** Control the agent by writing commands to a file.
*   **Extensible:** Easily add new commands to the agent.
*   **AutoHotkey v2:** Written in the latest version of AutoHotkey.

## Getting Started

### Prerequisites

*   AutoHotkey v2 installed.

### Running the Agent

1.  Run the `src/mcp.ahk` script.
2.  The agent will start and wait for commands.

### Sending Commands

1.  Create a file named `commands.txt` in the same directory as the agent.
2.  Write commands to the file, one per line.
3.  The agent will automatically process the commands.

**Example Commands:**

```
msgbox,Hello World
exit
```

### Running the Test Script

The `tests/test_mcp.ahk` script provides a simple way to test the agent.

1.  Make sure the agent is running.
2.  Run the `tests/test_mcp.ahk` script.
3.  The script will create a `commands.txt` file with test commands.
4.  The agent will execute the commands, displaying a message box and then exiting.