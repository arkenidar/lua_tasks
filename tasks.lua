#!/usr/bin/env lua

-- Lua kit by TenCent : https://marketplace.visualstudio.com/items?itemName=yinfei.luahelper

-- debug Lua with LuaPanda : https://marketplace.visualstudio.com/items?itemName=stuartwang.luapanda

-- LuaPanda debugger for attach mode
require("LuaPanda").start("127.0.0.1", 8818)

--[[ launch.json configuration for LuaPanda attach mode
        {
            /* require("LuaPanda").start("127.0.0.1", 8818) */
            "name": "LuaPanda - Attach (8818)",
            "type": "lua",
            "request": "attach",
            "stopOnEntry": false
        }
]]

-- Simple Task Manager
-- Save this as `task.lua` and run with: lua task.lua

local tasks = {}             -- Table to hold tasks
local filename = "tasks.txt" -- File where tasks are saved

-- Load tasks from file on startup
local function load_tasks()
    local file = io.open(filename, "r")
    if not file then return end
    for line in file:lines() do
        -- Each line format: description|done
        local desc, done = line:match("([^|]+)|([^|]+)")
        if desc and done then
            table.insert(tasks, { desc = desc, done = (done == "true") })
        end
    end
    file:close()
end

-- Save tasks to file
local function save_tasks()
    local file = io.open(filename, "w")
    if not file then
        print("Error: Could not save tasks!")
        return
    end
    for _, t in ipairs(tasks) do
        file:write(t.desc .. "|" .. tostring(t.done) .. "\n")
    end
    file:close()
end

-- Add a new task
local function add_task(desc)
    table.insert(tasks, { desc = desc, done = false })
    save_tasks()
    print("Task added: " .. desc)
end

-- List all tasks
local function list_tasks()
    if #tasks == 0 then
        print("No tasks yet.")
        return
    end
    print("\nYour tasks:")
    for i, t in ipairs(tasks) do
        local status = t.done and "[X]" or "[ ]"
        print(string.format("%2d. %s %s", i, status, t.desc))
    end
    print()
end

-- Mark a task as done
local function mark_done(index)
    local t = tasks[index]
    if t then
        t.done = true
        save_tasks()
        print("Task marked done: " .. t.desc)
    else
        print("Invalid task number.")
    end
end

-- Delete a task
local function delete_task(index)
    if tasks[index] then
        local removed = table.remove(tasks, index)
        save_tasks()
        print("Task deleted: " .. removed.desc)
    else
        print("Invalid task number.")
    end
end

-- Main menu loop
local function main()
    load_tasks()
    print("=== Simple Task Manager ===")
    while true do
        print("\nCommands: (a)dd, (l)ist, (d)one, (r)emove, (q)uit")
        io.write("Choice: ")
        io.flush()
        local choice = io.read()
        if not choice then break end
        choice = choice:lower():match("^%s*(.-)%s*$") -- trim whitespace

        if choice == "a" or choice == "add" then
            io.write("Task description: ")
            io.flush()
            local desc = io.read()
            if desc and desc ~= "" then
                add_task(desc)
            else
                print("Description cannot be empty.")
            end
        elseif choice == "l" or choice == "list" then
            list_tasks()
        elseif choice == "d" or choice == "done" then
            list_tasks()
            if #tasks > 0 then
                io.write("Task number to mark done: ")
                io.flush()
                local num = tonumber(io.read())
                if num then mark_done(num) end
            end
        elseif choice == "r" or choice == "remove" then
            list_tasks()
            if #tasks > 0 then
                io.write("Task number to remove: ")
                io.flush()
                local num = tonumber(io.read())
                if num then delete_task(num) end
            end
        elseif choice == "q" or choice == "quit" then
            print("Goodbye!")
            break
        else
            print("Unknown command. Try again.")
        end
    end
end

-- Run the app
main()
