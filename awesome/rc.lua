-- Attempt to load LuaRocks loader if available (for external Lua modules)
pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
local beautiful = require("beautiful")

-- Error handler
require("main.error-handling")

RC = {}
RC.vars = require("main.user-variables")

local main = {
    layouts = require("main.layouts"),
    tags = require("main.tags")
}

RC.layouts = main.layouts()
RC.tags = main.tags()

modkey = RC.vars.modkey



-- Set keys
root.keys(gears.table.join(
    awful.key({ modkey,           }, "q", awesome.quit,
              {description = "quit awesome", group = "awesome"})
))
