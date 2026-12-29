hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("/run/current-system/sw/libexec/pam_kwallet_init")
end)
