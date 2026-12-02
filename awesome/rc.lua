-- If LuaRocks is installed, make sure that packages installed through it are
-- found (e.g. lgi). If LuaRocks is not installed, do nothing.
pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
require("awful.autofocus")
-- Widget and layout library
local wibox = require("wibox")
-- Theme handling library
local beautiful = require("beautiful")
-- Notification library
local naughty = require("naughty")
local menubar = require("menubar")
local hotkeys_popup = require("awful.hotkeys_popup")


-- Error handling
require("main.error-handling")
-- Statusbar
require("deco.statusbar")
-- Signals
require("main.signals")


RC = {}
RC.vars = require("main.user-variables")


local main = {
    layouts = require("main.layouts"),
    menu = require("main.menu"),
    tags = require("main.tags"),
    rules = require("main.rules"),
}

RC.tags = main.tags()
RC.mainmenu = main.menu()
RC.launcher = awful.widget.launcher({ image = beautiful.awesome_icon, menu = RC.mainmenu })

menubar.utils.terminal = RC.vars.terminal -- Set the terminal for applications that require its

local binding = {
    globalkeys = require("binding.globalkeys"),
    clientkeys = require("binding.clientkeys"),
    globalbuttons = require("binding.globalbuttons"),
    clientbuttons = require("binding.clientbuttons"),
    bindtotags = require("binding.bindtotags"),
}

RC.globalkeys = binding.globalkeys()
RC.globalkeys = binding.bindtotags(RC.globalkeys)

-- Set keys
root.keys(RC.globalkeys)
root.buttons(binding.globalbuttons)

-- Rules
awful.rules.rules = main.rules(binding.clientkeys, binding.clientbuttons)