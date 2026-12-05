-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Hex voice dictation: tap to start, tap again to stop and paste.
o.bind("SUPER + H", "Hex dictate", "hex dictation toggle")

-- SUPER+RETURN opens the Herdr app (default terminal binding replaced);
-- SUPER+CTRL+RETURN herdr binding removed.
hl.unbind("SUPER + RETURN")
hl.unbind("SUPER + CTRL + RETURN")
hl.unbind("SUPER + ALT + RETURN")
o.bind("SUPER + RETURN", "Herdr", "herdr-app")

-- Omarchy Cleaner: unbind packaged defaults for removed apps (2026-08-16)
hl.unbind("SUPER + SHIFT + A")
hl.unbind("SUPER + SHIFT + ALT + A")
hl.unbind("SUPER + SHIFT + ALT + E")
hl.unbind("SUPER + SHIFT + ALT + G")
hl.unbind("SUPER + SHIFT + ALT + X")
hl.unbind("SUPER + SHIFT + C")
hl.unbind("SUPER + SHIFT + CTRL + G")
hl.unbind("SUPER + SHIFT + D")
hl.unbind("SUPER + SHIFT + E")
hl.unbind("SUPER + SHIFT + P")
hl.unbind("SUPER + SHIFT + S")
hl.unbind("SUPER + SHIFT + X")
hl.unbind("SUPER + SHIFT + Y")

-- Omarchy Cleaner: unbind packaged defaults for removed apps (2026-08-16)
hl.unbind("SUPER + SHIFT + ALT + M")

-- Show/hide the top bar (battery, wifi, clock) on demand. Hidden by default via
-- `omarchy toggle bar on` (flag: ~/.local/state/omarchy/toggles/bar-off).
o.bind("SUPER + Y", "Toggle top bar", "omarchy toggle bar")
