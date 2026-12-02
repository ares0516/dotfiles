-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
local hotkeys_popup = require("awful.hotkeys_popup")

local _M = {}
local modkey = RC.vars.modkey

---------------------------------------------------------------------------

function _M.get()
    local globalkeys = {}

    -- Awesome Test
    globalkeys = gears.table.join(globalkeys,
        awful.key({ modkey,           }, "s",      hotkeys_popup.show_help,
                  {description="show help", group="awesome"}),
        awful.key({ modkey,"Control" }, "r", awesome.restart,
                  {description = "reload awesome", group = "awesome"}),
        awful.key({ modkey,"Shift"   }, "q", awesome.quit,
                  {description = "quit awesome", group = "awesome"})
    )

    -- Layout manipulation

    -- Standard program
    globalkeys = gears.table.join(globalkeys,
        awful.key({ modkey,           }, "Return", function () awful.spawn(RC.vars.terminal) end,
                  {description = "open a terminal", group = "launcher"})
    )
    -- Prompt

    -- Menubar

    return globalkeys
end


---------------------------------------------------------------------------

return setmetatable({}, { __call = function(_, ...) return _M.get(...) end })