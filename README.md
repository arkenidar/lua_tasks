# Lua Tasks

A simple command-line task manager written in Lua. Manage your to-do list with an interactive terminal interface.

## Features

- ✅ Add new tasks
- 📋 List all tasks with completion status
- ✔️ Mark tasks as done
- 🗑️ Remove tasks
- 💾 Persistent storage (tasks saved to `tasks.txt`)
- 🐛 Built-in debugger support (LuaPanda)

## Requirements

- Lua 5.1 or compatible version (LuaJIT, Lua 5.2, 5.3, 5.4)
- Optional: VSCode with LuaPanda extension for debugging

## Installation

### Quick Start

1. Clone or download this repository
2. Make the script executable (Linux/Mac):
   ```bash
   chmod +x tasks.lua
   ```
3. Run the program:
   ```bash
   lua tasks.lua
   # or
   lua5.1 tasks.lua
   # or
   ./tasks.lua
   ```

### For Development with Debugging

1. Install VSCode extensions:
   ```bash
   code --install-extension stuartwang.luapanda
   # or
   code --install-extension yinfei.luahelper
   ```

2. The `LuaPanda.lua` module is already included in the project

3. See [debug.md](debug.md) for detailed debugging setup

## Usage

When you run the program, you'll see an interactive menu:

```
=== Simple Task Manager ===

Commands: (a)dd, (l)ist, (d)one, (r)emove, (q)uit
Choice:
```

### Commands

| Command | Alias | Description |
|---------|-------|-------------|
| `a` | `add` | Add a new task |
| `l` | `list` | List all tasks |
| `d` | `done` | Mark a task as complete |
| `r` | `remove` | Delete a task |
| `q` | `quit` | Exit the program |

### Example Session

```
Choice: a
Task description: Buy groceries
Task added: Buy groceries

Choice: a
Task description: Write documentation
Task added: Write documentation

Choice: l

Your tasks:
 1. [ ] Buy groceries
 2. [ ] Write documentation

Choice: d

Your tasks:
 1. [ ] Buy groceries
 2. [ ] Write documentation

Task number to mark done: 1
Task marked done: Buy groceries

Choice: l

Your tasks:
 1. [X] Buy groceries
 2. [ ] Write documentation

Choice: q
Goodbye!
```

## File Structure

```
lua_tasks/
├── README.md           # This file
├── debug.md           # Debugging documentation
├── tasks.lua          # Main program
├── tasks.txt          # Task storage (auto-generated)
├── LuaPanda.lua       # Debugger module (for development)
└── .vscode/
    └── launch.json    # VSCode debug configuration
```

## Data Storage

Tasks are automatically saved to `tasks.txt` in the following format:
```
Task description|false
Another task|true
```

Each line contains:
- Task description
- Completion status (`true` or `false`)

The file is created automatically on the first task addition.

## Development

### Running Without Debugger

To run without the debugger (faster startup), comment out the LuaPanda line in `tasks.lua`:

```lua
-- require("LuaPanda").start("127.0.0.1", 8818)
```

### Debugging

For VSCode debugging setup and configuration, see [debug.md](debug.md).

Quick debug steps:
1. Start the program: `lua5.1 tasks.lua`
2. In VSCode, press `F5` to attach debugger
3. Set breakpoints and debug as needed

### Code Structure

- `load_tasks()` - Loads tasks from file on startup
- `save_tasks()` - Saves tasks to file after modifications
- `add_task(desc)` - Adds a new task
- `list_tasks()` - Displays all tasks
- `mark_done(index)` - Marks a task as complete
- `delete_task(index)` - Removes a task
- `main()` - Main program loop with user interface

## Customization

### Change Storage File

Edit the filename constant in `tasks.lua`:
```lua
local filename = "tasks.txt"  -- Change to your preferred filename
```

### Change Debug Port

Edit both files:

**tasks.lua:**
```lua
require("LuaPanda").start("127.0.0.1", 8818)  -- Change port here
```

**.vscode/launch.json:**
```json
{
    "port": 8818  // Change to match tasks.lua
}
```

## Troubleshooting

### Script Won't Execute (Exit Code 126)
```bash
chmod +x tasks.lua
```

### Module 'LuaPanda' Not Found
Only needed for debugging. Either:
- Comment out the `require("LuaPanda")` line
- Ensure `LuaPanda.lua` is in the project directory

### Tasks Not Saving
- Check write permissions in the current directory
- Ensure disk space is available
- Verify `tasks.txt` isn't locked by another program

## License

This is free and unencumbered software released into the public domain.

## Contributing

Feel free to submit issues, fork the repository, and create pull requests for any improvements.

## Resources

- [Lua 5.1 Reference Manual](https://www.lua.org/manual/5.1/)
- [LuaPanda Debugger](https://marketplace.visualstudio.com/items?itemName=stuartwang.luapanda)
- [Lua Helper Extension](https://marketplace.visualstudio.com/items?itemName=yinfei.luahelper)
- [Debugging Guide](debug.md)
