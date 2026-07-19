uefi.devs = {}
uefi.selectedDrive = 1

uefi.scanDrives = function()
  uefi.devs = {}
  for a in component.list("filesystem") do
    if a ~= computer.getBootAddress() then
      table.insert(uefi.devs, a)
    end
  end
end

uefi.drawContent = function()
  if not uefi.gpu then return end
  uefi.call(uefi.gpu, "setBackground", 0x0000AA)
  uefi.call(uefi.gpu, "setForeground", 0xFFFFFF)

  if uefi.currentTab == 1 then
    uefi.call(uefi.gpu, "set", 4, 5, "ОЗУ Доступно: " .. math.floor(computer.totalMemory()/1024) .. " KB")
    uefi.call(uefi.gpu, "set", 4, 6, "Время работы: " .. math.floor(computer.uptime()) .. " сек")
  elseif uefi.currentTab == 2 then
    uefi.call(uefi.gpu, "set", 4, 5, "Выберите приоритет загрузки (Dual Boot):")
    for idx = 1, 2 do
      local addr = uefi.devs[idx]
      local focused = (idx == uefi.selectedDrive)
      uefi.call(uefi.gpu, "setForeground", focused and 0x00FF00 or 0x888888)
      local txt = addr and ("HDD: " .. addr:sub(1,8) .. "...") or "Слот пуст"
      uefi.call(uefi.gpu, "set", 5, 6 + idx, (focused and "-> " or "   ") .. string.format("[OS %d] ", idx) .. txt)
    end
  elseif uefi.currentTab == 3 then
    uefi.call(uefi.gpu, "setForeground", 0xFFFFFF)
    uefi.call(uefi.gpu, "set", 4, 5, "-> Сохранить настройки и запустить ОС")
    uefi.call(uefi.gpu, "set", 4, 6, "   Перезагрузить компьютер")
  end
end
