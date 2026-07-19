uefi.saveConfig = function()
  local target = uefi.devs[uefi.selectedDrive]
  if target then
    computer.setBootAddress(target)
    return true
  end
  return false
end
