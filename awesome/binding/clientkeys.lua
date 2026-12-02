-- Standard awesome library
local gears = require("gears")
local awful = require("awful")

local _M = {}
local modkey = RC.vars.modkey

---------------------------------------------------------------------------

function _M.get()
  local clientkeys = {}
  clientkeys = gears.table.join(clientkeys,
    awful.key({ modkey, }, "f",
      function(c)
        c.fullscreen = not c.fullscreen
        c:raise()
      end,
      { description = "toggle fullscreen", group = "client" })
  )
  return clientkeys
end

---------------------------------------------------------------------------

return setmetatable({}, { __call = function(_, ...) return _M.get(...) end })
