-- Optional Hyprland Lua fragment. Load a reviewed local copy from looknfeel.lua.
local state = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name", "r")
if not state then return end
local active = state:read("*l")
state:close()
if active ~= "tidal-glass" then return end

hl.config({
  decoration = {
    rounding = 14,
    shadow = { enabled = true, range = 16, render_power = 3, color = "rgba(07111c66)" },
    blur = {
      enabled = true,
      size = 6,
      passes = 2,
      xray = false,
      popups = true,
      popups_ignorealpha = 0.01,
      input_methods = true,
      input_methods_ignorealpha = 0.01,
    },
  },
})

-- Omarchy's bar surface can span the whole screen. Only blur its painted strip.
hl.layer_rule({
  match = { namespace = "^omarchy-bar$" },
  blur = true,
  blur_popups = true,
  xray = false,
  ignore_alpha = 0.3,
})

-- These surfaces have clear margins around their painted cards.
hl.layer_rule({
  match = { namespace = "^omarchy-(dock|notifications|osd|keyboard-panel|reminders|network-qr|network-speedtest|disk-speedtest|agent-titles|agent-title-editor)$" },
  blur = true,
  blur_popups = true,
  xray = false,
  ignore_alpha = 0.01,
})

-- Fullscreen pickers also paint a dim scrim (0.34–0.50). Keep that region
-- sharp and frost the denser menu, selected content and dialog surfaces.
hl.layer_rule({
  match = { namespace = "^omarchy-(menu|clipboard|emojis|image-selector|polkit)$" },
  blur = true,
  blur_popups = true,
  xray = false,
  ignore_alpha = 0.51,
})
