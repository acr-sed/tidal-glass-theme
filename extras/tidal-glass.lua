-- Optional Hyprland 0.55+ Lua fragment. Load a reviewed local copy from looknfeel.lua.
local state = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name", "r")
if not state then return end
local active = state:read("*l")
state:close()
if active ~= "tidal-glass" then return end

hl.config({
  decoration = {
    rounding = 14,
    shadow = { enabled = true, range = 16, render_power = 3, color = "rgba(07111c66)" },
    blur = { enabled = true, size = 5, passes = 2 },
  },
})
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-menu|omarchy-osd|omarchy-notifications)$" },
  blur = true,
  ignore_alpha = 0.15,
})
