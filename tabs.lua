uefi.tabs = {"Главная", "Загрузка", "Выход"}
uefi.currentTab = 1

uefi.drawTabs = function()
  if not uefi.gpu then return end
  uefi.call(uefi.gpu, "setBackground", 0xAAAAAA)
  uefi.call(uefi.gpu, "fill", 1, 1, uefi.w, 1, " ")
  
  local sx = 2
  for idx, name in ipairs(uefi.tabs) do
    if idx == uefi.currentTab then
      uefi.call(uefi.gpu, "setBackground", 0x000000)
      uefi.call(uefi.gpu, "setForeground", 0xFFFFFF)
    else
      uefi.call(uefi.gpu, "setBackground", 0xAAAAAA)
      uefi.call(uefi.gpu, "setForeground", 0x000000)
    end
    uefi.call(uefi.gpu, "set", sx, 1, "  " .. name .. "  ")
    sx = sx + #name + 5
  end
end
