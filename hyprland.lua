-- Herculon — 1970s Walnut Paneling / Tobacco Stripe / Lamp Glow
-- Omarchy 4.5+ theme-level presentation only.
local activeBorderColor = { colors = { "rgb(F69501)", "rgb(C59524)" }, angle = 45 }
local inactiveBorderColor = "rgba(614210AA)"
local shadowColor = "rgba(080602BB)"
local shellSurfaces = "^(omarchy-bar|omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-network-qr|omarchy-network-speedtest|omarchy-disk-speedtest|omarchy-speed-test)$"

hl.config({
  general = {
    col = { active_border = activeBorderColor, inactive_border = inactiveBorderColor },
    border_size = 3,
    gaps_in = 10,
    gaps_out = 16,
  },
  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = "rgb(E2B52B)",
      border_locked_inactive = inactiveBorderColor,
    },
  },
  decoration = {
    rounding = 8,
    rounding_power = 2,
    blur = {
      enabled = true,
      size = 8,
      passes = 2,
      noise = 0.028,
      contrast = 0.94,
      brightness = 0.85,
      vibrancy = 0.14,
      vibrancy_darkness = 0.72,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 20,
      render_power = 4,
    },
  },
})

hl.curve("herculonSettle", { type = "bezier", points = { { 0.18, 0.98 }, { 0.30, 1 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.5, bezier = "herculonSettle", style = "popin 84%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.6, bezier = "easeInOutCubic", style = "popin 94%" })
hl.animation({ leaf = "border", enabled = true, speed = 4.8, bezier = "herculonSettle" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.2, bezier = "herculonSettle", style = "slide" })

hl.layer_rule({
  name = "herculon-shell-blur",
  match = { namespace = shellSurfaces },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
