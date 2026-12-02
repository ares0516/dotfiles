-- Attempt to load LuaRocks loader if available (for external Lua modules)
pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
local beautiful = require("beautiful")

-- Signals
require("main.signals")

-- Error handler
require("main.error-handling")

RC = {}
RC.vars = require("main.user-variables")

local main = {
    layouts = require("main.layouts"),
    tags = require("main.tags"),
    menu = require("main.menu"),
    rules = require("main.rules"),
}

local bindings = {
    globalkeys = require("binding.globalkeys"),
    clientkeys = require("binding.clientkeys"),
    globalbuttons = require("binding.globalbuttons"),
    clientbuttons = require("binding.clientbuttons"),
}

awful.rules.rules = main.rules(bindings.clientkeys, bindings.clientbuttons) -- Set rules

RC.layouts = main.layouts()
RC.tags = main.tags()
RC.main_menu = main.menu()
RC.launcher = awful.widget.launcher({ image = beautiful.awesome_icon, menu = RC.main_menu })
RC.globalkeys = bindings.globalkeys()
RC.globalbuttons = bindings.globalbuttons()
RC.clientkeys = bindings.clientkeys()
RC.clientbuttons = bindings.clientbuttons()

awful.rules.rules = main.rules(RC.clientkeys, RC.clientbuttons) -- Set rules

-- menubar.utils.terminal = RC.vars.terminal -- Set the terminal for applications that require it

modkey = RC.vars.modkey



-- Set keys
root.keys(RC.globalkeys)

-- Set buttons
root.buttons(RC.globalbuttons)
