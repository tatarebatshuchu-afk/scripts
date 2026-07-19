local c = component
uefi.call = function(addr, method, ...)
  local r = table.pack(pcall(c.invoke, addr, method, ...))
  if r[1] then return table.unpack(r, 2, r.n) end
end

uefi.loadOS = function(addr)
  local h, err = uefi.call(addr, "open", "/init.lua")
  if not h then return nil, "Файл /init.lua не найден на этом диске." end
  local buf = ""
  repeat
    local chunk = uefi.call(addr, "read", h, math.maxinteger or math.huge)
    buf = buf .. (chunk or "")
  until not chunk
  uefi.call(addr, "close", h)
  return load(buf, "=init", "t", _G)
end
