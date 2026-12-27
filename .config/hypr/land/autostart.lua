-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("steam -silent &")
  hl.exec_cmd("ferdium --disable-features=WebRtcAllowInputVolumeAdjustment --disable-audio-input-processing &")
  hl.exec_cmd("easyeffects &")
end)
