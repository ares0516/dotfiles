-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
local hotkeys_popup = require("awful.hotkeys_popup")

local _M = {}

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

    -- Tag browsing

    -- Layout manipulation

    -- Promot 

    -- Resize and Move

    return globalkeys
end

---------------------------------------------------------------------------

return setmetatable({}, { __call = function(_, ...) return _M.get(...) end })