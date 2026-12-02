-- Standard awesome library
local awful = require("awful")
local hotkeys_popup = require("awful.hotkeys_popup")
local beautiful = require("beautiful")

local _M = {}
local Menu = {}

-- reading
-- https://awesomewm.org/apidoc/popups_and_bars/awful.menu.html

------------------------------------------------------------------------

local terminal = RC.vars.terminal

local editor = os.getenv("EDITOR") or "nano"
local editor_cmd = terminal .. " -e " .. editor


Menu.awesome = {
    { "hotkeys", function() hotkeys_popup.show_help(nil, awful.screen.focused()) end },
    { "manual", terminal .. " -e man awesome" },
    { "edit config", editor_cmd .. " " .. awesome.conffile },
    { "restart", awesome.restart },
    { "quit", function() awesome.quit() end }
}

------------------------------------------------------------------------

function _M.get()
    local menu_items = {
        { "awesome", Menu.awesome, beautiful.awesome_icon },
        { "open terminal", terminal }
    }

    return awful.menu({ items = menu_items })
end

------------------------------------------------------------------------

return setmetatable({}, { __call = function(_, ...) return _M.get(...) end })