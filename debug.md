# Lua Debugger Configuration

This document describes the debugging setup for the Lua Tasks project using LuaPanda debugger.

## Extensions Required

- **LuaPanda** by stuartwang (stuartwang.luapanda)
  - https://marketplace.visualstudio.com/items?itemName=stuartwang.luapanda
  
- **Lua Helper** by yinfei (yinfei.luahelper) - Alternative option
  - https://marketplace.visualstudio.com/items?itemName=yinfei.luahelper

## Installation

### 1. Install VSCode Extension

Install LuaPanda extension from the VSCode marketplace or command line:
```bash
code --install-extension stuartwang.luapanda
```

### 2. Install LuaPanda.lua Module

The LuaPanda.lua file is bundled with the extension. Copy it to your project:
```bash
# Find and copy from extension directory
cp ~/.vscode/extensions/*/debugger/LuaPanda.lua ./
```

Current location: `/home/arkenidar/code/lua_tasks/LuaPanda.lua`

## Debugger Setup

### Attach Mode (Current Configuration)

#### tasks.lua Configuration

Add the following at the beginning of your Lua script:
```lua
-- LuaPanda debugger for attach mode
require("LuaPanda").start("127.0.0.1", 8818)
```

#### .vscode/launch.json Configuration

```json
{
    "configurations": [
        {
            "name": "LuaPanda - Attach (8818)",
            "type": "lua",
            "request": "attach",
            "stopOnEntry": false
        }
    ]
}
```

#### Usage Workflow

1. **Start the Lua program in a terminal:**
   ```bash
   lua5.1 tasks.lua
   ```
   The program will pause and wait for debugger connection on port 8818.

2. **Attach the debugger:**
   - Press `F5` in VSCode
   - Or select "LuaPanda - Attach (8818)" from the debug dropdown
   - Click the green play button

3. **Debug:**
   - Set breakpoints by clicking left of line numbers
   - Use debug toolbar to step through code (F10, F11, etc.)
   - Inspect variables in the Variables panel

## Launch Configuration Options

### Attach Mode Options

```json
{
    "name": "LuaPanda - Attach (8818)",
    "type": "lua",
    "request": "attach",
    "stopOnEntry": false,        // Stop at first line (true/false)
    "address": "127.0.0.1",      // Debug server address
    "port": 8818,                // Debug server port
    "cwd": "${workspaceFolder}"  // Working directory
}
```

### Launch Mode Options (Alternative)

For direct launch without manual terminal execution:

```json
{
    "name": "LuaPanda - Launch",
    "type": "lua",
    "request": "launch",
    "program": "${workspaceFolder}/tasks.lua",
    "luaFileExtension": ".lua",
    "cwd": "${workspaceFolder}",
    "console": "externalTerminal",  // Open in external terminal
    "luaPath": "lua5.1"             // Lua executable path
}
```

For launch mode, modify tasks.lua to:
```lua
-- LuaPanda debugger for launch mode
require("LuaPanda").start()  -- No host/port needed
```

## Common Settings

### Port Configuration

Default port is 8818. To change:

**In tasks.lua:**
```lua
require("LuaPanda").start("127.0.0.1", 9999)  -- Change to desired port
```

**In launch.json:**
```json
{
    "request": "attach",
    "port": 9999  // Must match tasks.lua port
}
```

### Stop on Entry

- `"stopOnEntry": true` - Debugger pauses at first line
- `"stopOnEntry": false` - Runs until first breakpoint

### Console Options

- `"console": "integratedTerminal"` - Uses VSCode terminal
- `"console": "externalTerminal"` - Opens separate terminal window
- `"console": "internalConsole"` - Debug console only (no stdin)

## Troubleshooting

### Port Already in Use

If you get a port binding error:
```bash
# Find and kill process using port 8818
lsof -ti:8818 | xargs kill -9
```

Or use a different port in both tasks.lua and launch.json.

### Module Not Found

If you get `module 'LuaPanda' not found`:

1. Verify LuaPanda.lua is in the project directory
2. Or add to LUA_PATH:
   ```bash
   export LUA_PATH="./?.lua;$LUA_PATH"
   lua5.1 tasks.lua
   ```

### Permission Denied (Exit Code 126)

Make the script executable:
```bash
chmod +x tasks.lua
```

### Connection Timeout

1. Ensure the Lua program is running before attaching
2. Check firewall isn't blocking port 8818
3. Verify port number matches in both files

## Debug Commands

| Key | Action |
|-----|--------|
| F5 | Start/Continue |
| F10 | Step Over |
| F11 | Step Into |
| Shift+F11 | Step Out |
| Ctrl+Shift+F5 | Restart |
| Shift+F5 | Stop |

## Additional Resources

- [LuaPanda Documentation](https://github.com/Tencent/LuaPanda)
- [VSCode Debugging Guide](https://code.visualstudio.com/docs/editor/debugging)
- [Lua 5.1 Reference Manual](https://www.lua.org/manual/5.1/)
