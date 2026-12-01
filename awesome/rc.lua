-- Attempt to load LuaRocks loader if available (for external Lua modules)
pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
local beautiful = require("beautiful")

-- Error handler
require("main.error-handling")

modkey = "Mod4"



-- Set keys
root.keys(gears.table.join(
    awful.key({ modkey,           }, "q", awesome.quit,
              {description = "quit awesome", group = "awesome"})
))
