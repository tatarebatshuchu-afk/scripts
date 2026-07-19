uefi.gpu = component.list("gpu")()
uefi.scr = component.list("screen")()
uefi.w, uefi.h = 60, 15

uefi.drawMenu = function()
  if not uefi.gpu then return end
  uefi.call(uefi.gpu, "setBackground", 0x0000AA)
  uefi.call(uefi.gpu, "fill", 1, 1, uefi.w, uefi.h, " ")
  uefi.call(uefi.gpu, "setForeground", 0xFFFFFF)
  uefi.call(uefi.gpu, "set", 3, 2, "=== APTIO UEFI SETUP UTILITY (v5.0) ===")
  uefi.call(uefi.gpu, "set", 1, 3, string.rep("═", uefi.w))
end
