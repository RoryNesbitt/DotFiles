------------------
--- NOCTALIA   ---
------------------
-- Layer rules from https://docs.noctalia.dev/noctalia/compositor-settings/hyprland/

-- Noctalia animates its own surfaces
hl.layer_rule({
  name = "noctalia-no-anim",
  match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },
  no_anim = true,
})

-- Blur behind bar, panels, notifications
hl.layer_rule({
  name = "noctalia-blur",
  match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

-- Settings window floats
hl.window_rule({
  match = { class = "dev.noctalia.Noctalia" },
  float = true,
  size = "monitor_w*0.5625 monitor_h*0.85",
})

local ok, noctalia = pcall(require, "noctalia")
if ok then noctalia.apply_theme() end
