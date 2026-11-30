# Hyprland keybinds. Written as plain Lua (loops/helpers are much nicer than `_args` lists).
# `mainMod` is defined in hyprland.nix (settings.mainMod._var).
{...}: {
  flake.modules.homeManager.desktopHyprland = {...}: {
    wayland.windowManager.hyprland.extraConfig = ''
      -- Helpers ------------------------------------------------------------------
      -- Launch apps as systemd scopes via UWSM (proper cgroups, logs, clean shutdown).
      local function app(cmd) return hl.dsp.exec_cmd("uwsm app -- " .. cmd) end
      -- Noctalia IPC (also shows the OSD for volume / brightness).
      local function shell(cmd) return hl.dsp.exec_cmd("noctalia msg " .. cmd) end

      local function bind(keys, dispatcher, opts) hl.bind(keys, dispatcher, opts) end
      local function mod(keys) return mainMod .. " + " .. keys end

      local repeat_locked = { locked = true, repeating = true }
      local locked = { locked = true }

      -- Apps ---------------------------------------------------------------------
      bind(mod("Return"),         app("kitty"),                      { desc = "Terminal" })
      bind(mod("E"),              app("nautilus --new-window"),      { desc = "File manager" })
      bind(mod("B"),              app("zen-beta"),                   { desc = "Browser" })
      bind(mod("SHIFT + C"),      hl.dsp.exec_cmd("hyprpicker -a"),  { desc = "Color picker" })

      -- Noctalia shell -----------------------------------------------------------
      bind(mod("SPACE"),          shell("panel-toggle launcher"),        { desc = "Launcher" })
      bind(mod("S"),              shell("panel-toggle control-center"),  { desc = "Control center" })
      bind(mod("V"),              shell("panel-toggle clipboard"),       { desc = "Clipboard history" })
      bind(mod("W"),              shell("panel-toggle wallpaper"),       { desc = "Wallpapers" })
      bind(mod("comma"),          shell("settings-toggle"),              { desc = "Shell settings" })
      bind(mod("period"),         shell("panel-toggle launcher /emo"),   { desc = "Emoji picker" })
      bind(mod("N"),              shell("notification-dnd-toggle"),      { desc = "Do not disturb" })
      bind(mod("Escape"),         shell("panel-toggle session"),         { desc = "Session menu" })
      bind("CTRL + ALT + Delete", shell("panel-toggle session"),         { desc = "Session menu" })
      bind(mod("L"),              shell("session lock"),                 { desc = "Lock" })
      bind("ALT + TAB",           shell("window-switcher hold"),         { desc = "Window switcher" })
      bind("ALT + SHIFT + TAB",   shell("window-switcher hold reverse"), { desc = "Window switcher (reverse)" })

      -- Screenshots (Noctalia)
      bind("Print",               shell("screenshot-region"),     { desc = "Screenshot region" })
      bind(mod("SHIFT + S"),      shell("screenshot-region"),     { desc = "Screenshot region" })
      bind("SHIFT + Print",       shell("screenshot-fullscreen"), { desc = "Screenshot screen" })
      bind("ALT + Print",         shell("screenshot-window"),     { desc = "Screenshot window" })

      -- Windows ------------------------------------------------------------------
      bind(mod("Q"),              hl.dsp.window.close(),                        { desc = "Close window" })
      bind(mod("SHIFT + Q"),      hl.dsp.window.kill(),                         { desc = "Kill window" })
      bind(mod("F"),              hl.dsp.window.fullscreen({ mode = "fullscreen" }), { desc = "Fullscreen" })
      bind(mod("M"),              hl.dsp.window.fullscreen({ mode = "maximized" }),  { desc = "Maximize" })
      bind(mod("T"),              hl.dsp.window.float({ action = "toggle" }),   { desc = "Toggle floating" })
      bind(mod("C"),              hl.dsp.window.center(),                       { desc = "Center window" })
      bind(mod("P"),              hl.dsp.window.pin(),                          { desc = "Pin window" })
      bind(mod("J"),              hl.dsp.layout("togglesplit"),                 { desc = "Toggle split" })
      bind(mod("G"),              hl.dsp.group.toggle(),                        { desc = "Toggle group" })
      bind(mod("CTRL + Tab"),     hl.dsp.group.next(),                          { desc = "Next in group" })

      local directions = { left = "left", right = "right", up = "up", down = "down" }
      for key, dir in pairs(directions) do
        bind(mod(key),            hl.dsp.focus({ direction = dir }))
        bind(mod("SHIFT + " .. key), hl.dsp.window.swap({ direction = dir }))
      end

      bind(mod("CTRL + left"),  hl.dsp.window.resize({ x = -40, y = 0,   relative = true }), { repeating = true })
      bind(mod("CTRL + right"), hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }), { repeating = true })
      bind(mod("CTRL + up"),    hl.dsp.window.resize({ x = 0,   y = -40, relative = true }), { repeating = true })
      bind(mod("CTRL + down"),  hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }), { repeating = true })

      -- Mouse: SUPER + LMB drag to move, SUPER + RMB drag to resize
      bind(mod("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
      bind(mod("mouse:273"), hl.dsp.window.resize(), { mouse = true })

      -- Workspaces ---------------------------------------------------------------
      for i = 1, 10 do
        local key = i % 10 -- 10 maps to key 0
        bind(mod(key),                hl.dsp.focus({ workspace = i }))
        bind(mod("SHIFT + " .. key),  hl.dsp.window.move({ workspace = i }))
        bind(mod("ALT + " .. key),    hl.dsp.window.move({ workspace = i, follow = false }))
      end
      bind(mod("Tab"),             hl.dsp.focus({ workspace = "previous" }), { desc = "Previous workspace" })
      bind(mod("Page_Down"),       hl.dsp.focus({ workspace = "e+1" }))
      bind(mod("Page_Up"),         hl.dsp.focus({ workspace = "e-1" }))
      bind(mod("mouse_down"),      hl.dsp.focus({ workspace = "e+1" }))
      bind(mod("mouse_up"),        hl.dsp.focus({ workspace = "e-1" }))

      -- Scratchpad
      bind(mod("X"),               hl.dsp.workspace.toggle_special("scratch"), { desc = "Scratchpad" })
      bind(mod("SHIFT + X"),       hl.dsp.window.move({ workspace = "special:scratch" }))

      -- Media / hardware keys (work on the lock screen too) ----------------------
      bind("XF86AudioRaiseVolume",  shell("volume-up"),       repeat_locked)
      bind("XF86AudioLowerVolume",  shell("volume-down"),     repeat_locked)
      bind("XF86AudioMute",         shell("volume-mute"),     locked)
      bind("XF86AudioMicMute",      shell("mic-mute"),        locked)
      bind("XF86MonBrightnessUp",   shell("brightness-up"),   repeat_locked)
      bind("XF86MonBrightnessDown", shell("brightness-down"), repeat_locked)
      bind("XF86AudioPlay",         shell("media toggle"),    locked)
      bind("XF86AudioPause",        shell("media toggle"),    locked)
      bind("XF86AudioNext",         shell("media next"),      locked)
      bind("XF86AudioPrev",         shell("media previous"),  locked)
    '';
  };
}
