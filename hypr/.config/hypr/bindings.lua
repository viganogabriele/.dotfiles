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

-- Restore my pre-Quattro app bindings over the defaults they collided with.
hl.unbind("SUPER + SHIFT + A") -- was: ChatGPT
o.bind("SUPER + SHIFT + A", "Chromium", { launch = "chromium" })

hl.unbind("SUPER + SHIFT + C") -- was: Calendar
o.bind("SUPER + SHIFT + C", "Editor", { launch = "code" })

hl.unbind("SUPER + SHIFT + P") -- was: Google Photos
o.bind("SUPER + SHIFT + P", "Passwords", { launch = "1password" })

hl.unbind("SUPER + SHIFT + S") -- was: Google Maps
o.bind("SUPER + SHIFT + S", "Spotify", { launch = "spotify", focus = "spotify" })

hl.unbind("SUPER + SHIFT + D") -- was: Docker
o.bind("SUPER + SHIFT + D", "T3 Code (background)", "t3code-launch-if-missing")

hl.unbind("SUPER + SHIFT + O") -- was: Obsidian
o.bind("SUPER + SHIFT + O", "Btop", 'omarchy-launch-or-focus Btop "omarchy-launch-tui btop"')

-- WhatsApp instead of Gemini/Signal on SUPER+SHIFT+G; SUPER+SHIFT+ALT+G keeps the default WhatsApp binding too.
hl.unbind("SUPER + SHIFT + G") -- was: Signal
o.bind("SUPER + SHIFT + G", "WhatsApp", 'omarchy-launch-or-focus-webapp WhatsApp "https://web.whatsapp.com/"')
o.bind("SUPER + SHIFT + H", "GitHub", 'omarchy launch browser "https://github.com/viganogabriele"')

-- Match Telegram's window class, not a generic title containing "Telegram".
-- This avoids focusing terminals whose title happens to mention Telegram.
-- Omarchy 4.5 put Activity (btop) on SUPER+SHIFT+T: move it to SUPER+SHIFT+K.
hl.unbind("SUPER + SHIFT + T") -- was: Activity (btop)
o.bind("SUPER + SHIFT + K", "Activity", { tui = "btop" })
o.bind("SUPER + SHIFT + T", "Telegram", "omarchy-launch-or-focus 'org[.]telegram[.]desktop' Telegram")

-- Claude / ChatGPT web. Omarchy 4.5 put input-language cycling on SUPER+I and
-- SUPER+SHIFT+I; drop it so these keys only open ChatGPT / Codex.
-- Always opens a new browser window (not focus-if-open).
hl.unbind("SUPER + I") -- was: Switch input language
hl.unbind("SUPER + SHIFT + I") -- was: Switch input language back
-- (IT <-> US-intl is Shift+Caps Lock, see input.lua.)
o.bind("SUPER + U", "Claude", 'omarchy-launch-webapp "https://claude.ai/new"')
o.bind("SUPER + I", "ChatGPT", 'omarchy-launch-webapp "https://chatgpt.com/"')

-- Claude Code / Codex CLI, mirroring SUPER+U / SUPER+I above but for the
-- terminal agents. Same bypass flags as the cx/cy shell aliases.
o.bind("SUPER + SHIFT + U", "Claude Code", "omarchy-launch-tui claude --permission-mode bypassPermissions")
o.bind("SUPER + SHIFT + I", "Codex", "omarchy-launch-tui codex -s danger-full-access -a never")

-- Media control using Super + Alt + Arrows.
-- These were actually bound by default to window-grouping (move window to
-- group on left/right) -- unbind those first.
hl.unbind("SUPER + ALT + RIGHT") -- was: Move window to group on right
hl.unbind("SUPER + ALT + LEFT") -- was: Move window to group on left
o.bind("SUPER + ALT + RIGHT", "Next track", "playerctl next")
o.bind("SUPER + ALT + LEFT", "Previous track", "playerctl previous")

-- Move every window on the active workspace to workspace N (SUPER+SHIFT+N
-- only moves the focused window). Free keys, no default to unbind.
-- Key "0" targets workspace 10, matching SUPER+0's convention.
local function move_workspace_windows(target)
  local ws = hl.get_active_workspace()
  for _, w in ipairs(hl.get_workspace_windows(ws)) do
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(target), window = w, follow = false }))
  end
  hl.dispatch(hl.dsp.focus({ workspace = tostring(target) }))
end

for i = 0, 9 do
  local workspace = (i == 0) and 10 or i
  o.bind("SUPER + CTRL + SHIFT + " .. i, "Move workspace to " .. workspace, function()
    move_workspace_windows(workspace)
  end)
end


-- BEGIN Voxtype push-to-talk
o.bind("F9", "Voxtype start recording", "voxtype record start")
o.bind("F9", "Voxtype stop recording", "voxtype record stop", { release = true })
-- END Voxtype push-to-talk

-- BEGIN Ruixen Shell
-- Ruixen non tocca le keybinding in fase di installazione, queste sono aggiunte a mano.
o.bind("SUPER + R", "Ruixen Settings",
  "omarchy-shell shell toggle ruixen.settings")
o.bind("SUPER + SHIFT + R", "Ruixen Settings: Audio",
  "omarchy-shell shell summon ruixen.settings '{\"section\":\"audio\"}'")
o.bind("SUPER + N", "Ruixen notch dashboard",
  "omarchy-shell ruixen.notch toggleDashboard")
-- END Ruixen Shell

hl.bind("CTRL + SHIFT + 2", hl.dsp.global("com.t3tools.T3Code:capture-window"))

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
end

-- Keep the pre-4.5 layout: SUPER+SPACE opens the app launcher, SUPER+ALT+SPACE the Omarchy menu.
hl.unbind("SUPER + SPACE")
hl.unbind("SUPER + ALT + SPACE")
o.bind("SUPER + SPACE", "Apps", "omarchy-shell omarchy.dock apps")
o.bind("SUPER + ALT + SPACE", "Omarchy menu", { menu = "root" })

-- fathom: begin
do
  local fathom = os.getenv("HOME") .. "/.config/omarchy/plugins/io.github.mtolhuys.fathom/hypr/fathom.lua"
  local file = io.open(fathom, "r")
  if file then
    file:close()
    pcall(dofile, fathom)
  end
end
-- fathom: end
