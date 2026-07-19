_G.uefi = {}
local component = require("component") or component

local function loadModule(path)
  local h = component.invoke(computer.getBootAddress(), "open", "/UEFI/" .. path)
  if not h then error("Не удалось открыть модуль: " .. path, 0) end
  local buf = ""
  repeat
    local chunk = component.invoke(computer.getBootAddress(), "read", h, 1024*64)
    buf = buf .. (chunk or "")
  until not chunk
  component.invoke(computer.getBootAddress(), "close", h)
  local func, err = load(buf, "=" .. path, "t", _G)
  if not func then error("Ошибка синтаксиса в " .. path .. ": " .. tostring(err), 0) end
  return func()
end

loadModule("io.lua")
loadModule("gui.lua")
loadModule("tabs.lua")
loadModule("choice.lua")
loadModule("save.lua")
loadModule("exit.lua")

return uefi.init()
