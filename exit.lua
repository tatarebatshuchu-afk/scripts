uefi.init = function()
  if uefi.gpu and uefi.scr then uefi.call(uefi.gpu, "bind", uefi.scr) end
  uefi.call(uefi.gpu, "setResolution", uefi.w, uefi.h)
  uefi.scanDrives()
  
  local loop = true
  while loop do
    uefi.drawMenu()
    uefi.drawTabs()
    uefi.drawContent()
    
    local ev, _, _, code = computer.pullSignal()
    if ev == "key_down" then
      if code == 203 then
        uefi.currentTab = uefi.currentTab - 1; if uefi.currentTab < 1 then uefi.currentTab = #uefi.tabs end
      elseif code == 205 then
        uefi.currentTab = uefi.currentTab + 1; if uefi.currentTab > #uefi.tabs then uefi.currentTab = 1 end
      elseif code == 200 or code == 208 then
        if uefi.currentTab == 2 then
          uefi.selectedDrive = uefi.selectedDrive == 1 and 2 or 1
        end
      elseif code == 28 then
        if uefi.currentTab == 2 and uefi.devs[uefi.selectedDrive] then
          uefi.saveConfig()
          loop = false
        elseif uefi.currentTab == 3 then
          uefi.saveConfig()
          loop = false
        end
      end
    end
  end

  uefi.call(uefi.gpu, "setBackground", 0)
  uefi.call(uefi.gpu, "fill", 1, 1, uefi.w, uefi.h, " ")
  
  local bootAddr = computer.getBootAddress()
  local status, result = uefi.loadOS(bootAddr)
  if not status then
    uefi.call(uefi.gpu, "setForeground", 0xFF0000)
    uefi.call(uefi.gpu, "set", 2, 2, "КРИТИЧЕСКАЯ ОШИБКА UEFI:")
    uefi.call(uefi.gpu, "set", 2, 4, tostring(result):sub(1, uefi.w - 4))
    while true do computer.pullSignal() end
  else
    return status()
  end
end
