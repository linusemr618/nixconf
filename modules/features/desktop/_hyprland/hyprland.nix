# Hyprland (>= 0.57, Lua config) session, managed by UWSM and started from GDM
# ("Hyprland (uwsm-managed)"). Coexists with the GNOME session.
{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktopHyprland = {
    lib,
    pkgs,
    ...
  }: {
    home-manager.sharedModules = [homeManager.desktopHyprland];

    programs.hyprland = {
      enable = true;
      # Session is a proper systemd unit tree (graphical-session.target, xdg autostart,
      # apps launched as scopes). Adds the "hyprland-uwsm" session entry.
      withUWSM = true;
      xwayland.enable = true;
    };

    # Shared with GNOME; pick "Hyprland (uwsm-managed)" on the login screen. The plain
    # "Hyprland" entry skips UWSM, so Noctalia and the session env would not start.
    services.displayManager.gdm.enable = true;

    xdg.portal = {
      enable = true;
      # programs.hyprland already adds xdg-desktop-portal-hyprland.
      extraPortals = [pkgs.xdg-desktop-portal-gtk];
      # Replaces the hyprland-portals.conf shipped by the package, so repeat `default`.
      config.hyprland = {
        default = ["hyprland" "gtk"];
        "org.freedesktop.impl.portal.FileChooser" = ["gtk"];
        "org.freedesktop.impl.portal.Secret" = ["gnome-keyring"];
      };
      # xdg-open goes through the portal; works for sandboxed and systemd-launched apps.
      xdgOpenUsePortal = true;
    };

    # Provided by GNOME too, but keep Hyprland self-sufficient if GNOME is ever dropped.
    services = {
      gnome.gnome-keyring.enable = true; # Secret Service (Noctalia, browsers, NM, ...)
      gvfs.enable = true; # trash, MTP, network mounts in Nautilus
      udisks2.enable = true; # removable drives
      # GNOME grabs the power key itself; in Hyprland logind would power off.
      logind.settings.Login.HandlePowerKey = lib.mkDefault "hibernate";
    };
    security.polkit.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
    ];
  };

  flake.modules.homeManager.desktopHyprland = {
    config,
    pkgs,
    ...
  }: {
    wayland.windowManager.hyprland = {
      enable = true;
      # Use the packages from the NixOS module (avoids version mismatches).
      package = null;
      portalPackage = null;
      # UWSM manages the systemd session; HM's integration conflicts with it.
      systemd.enable = false;
      configType = "lua"; # Hyprland >= 0.57 only reads hyprland.lua

      settings = {
        mainMod._var = "SUPER";

        monitor = [
          {
            output = "";
            mode = "preferred";
            position = "auto";
            scale = "auto";
          }
        ];

        config = {
          general = {
            gaps_in = 4;
            gaps_out = 8;
            border_size = 2;
            # Fallback colors; Noctalia's hyprland template overrides them (see extraConfig).
            col = {
              active_border = {
                colors = ["rgba(33ccffee)" "rgba(00ff99ee)"];
                angle = 45;
              };
              inactive_border = "rgba(595959aa)";
            };
            resize_on_border = true;
            layout = "dwindle";
          };

          decoration = {
            rounding = 10;
            rounding_power = 2;
            shadow = {
              enabled = true;
              range = 4;
              render_power = 3;
            };
            blur = {
              enabled = true;
              size = 3;
              passes = 2;
              vibrancy = 0.1696;
            };
          };

          animations.enabled = true;

          input = {
            kb_layout = "de"; # Hyprland ignores services.xserver.xkb
            numlock_by_default = true;
            follow_mouse = 1;
            sensitivity = 0;
            touchpad = {
              natural_scroll = true;
              disable_while_typing = true;
              tap_to_click = true;
              clickfinger_behavior = true;
            };
          };

          gestures.workspace_swipe_create_new = false;

          dwindle = {
            preserve_split = true;
            smart_split = false;
          };

          binds = {
            workspace_back_and_forth = true;
            allow_workspace_cycles = true;
          };

          misc = {
            disable_hyprland_logo = true;
            disable_splash_rendering = true;
            force_default_wallpaper = 0; # Noctalia draws the wallpaper
            focus_on_activate = true;
            mouse_move_enables_dpms = true;
            key_press_enables_dpms = true;
            enable_swallow = true;
            swallow_regex = "^(kitty)$";
          };

          layers.allow_new_top_layers_over_existing_fullscreen = true;

          xwayland.force_zero_scaling = true;

          cursor.hide_on_key_press = true;

          ecosystem = {
            no_update_news = true;
            no_donation_nag = true;
          };
        };

        gesture = [
          {
            fingers = 3;
            direction = "horizontal";
            action = "workspace";
          }
          {
            fingers = 4;
            direction = "up";
            action = "special";
            workspace_name = "scratch";
          }
        ];

        curve = [
          {
            _args = [
              "easeOutQuint"
              {
                type = "bezier";
                points = [[0.23 1] [0.32 1]];
              }
            ];
          }
          {
            _args = [
              "linear"
              {
                type = "bezier";
                points = [[0 0] [1 1]];
              }
            ];
          }
          {
            _args = [
              "almostLinear"
              {
                type = "bezier";
                points = [[0.5 0.5] [0.75 1]];
              }
            ];
          }
          {
            _args = [
              "quick"
              {
                type = "bezier";
                points = [[0.15 0] [0.1 1]];
              }
            ];
          }
          {
            _args = [
              "easy"
              {
                type = "spring";
                mass = 1;
                stiffness = 238.1191;
                damping = 24.21279333;
              }
            ];
          }
        ];

        animation = let
          anim = leaf: speed: curve: extra:
            {
              inherit leaf speed;
              enabled = true;
            }
            // curve
            // extra;
        in [
          (anim "global" 10 {bezier = "default";} {})
          (anim "border" 5.39 {bezier = "easeOutQuint";} {})
          (anim "windows" 4.79 {spring = "easy";} {})
          (anim "windowsIn" 4.1 {spring = "easy";} {style = "popin 87%";})
          (anim "windowsOut" 1.49 {bezier = "linear";} {style = "popin 87%";})
          (anim "fadeIn" 1.73 {bezier = "almostLinear";} {})
          (anim "fadeOut" 1.46 {bezier = "almostLinear";} {})
          (anim "fade" 3.03 {bezier = "quick";} {})
          (anim "layers" 3.81 {bezier = "easeOutQuint";} {})
          (anim "layersIn" 4 {bezier = "easeOutQuint";} {style = "fade";})
          (anim "layersOut" 1.5 {bezier = "linear";} {style = "fade";})
          (anim "fadeLayersIn" 1.79 {bezier = "almostLinear";} {})
          (anim "fadeLayersOut" 1.39 {bezier = "almostLinear";} {})
          (anim "workspaces" 1.94 {bezier = "almostLinear";} {style = "slide";})
          (anim "specialWorkspace" 1.94 {bezier = "almostLinear";} {style = "slidevert";})
          (anim "zoomFactor" 7 {bezier = "quick";} {})
        ];
      };
    };

    # lua-language-server support for ~/.config/hypr (HM only writes this when package != null).
    xdg.configFile."hypr/.luarc.json".text = builtins.toJSON {
      "workspace.library" = ["/run/current-system/sw/share/hypr/stubs"];
      "diagnostics.globals" = ["hl"];
    };

    # UWSM does not read HM session variables on its own (cursor, Qt theme, EDITOR, ...).
    xdg.configFile."uwsm/env".source = "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";

    home.pointerCursor = {
      enable = true;
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      size = 24;
      gtk.enable = true;
      x11.enable = true;
      hyprcursor.enable = true;
    };

    programs.kitty = {
      enable = true;
      font = {
        name = "JetBrainsMono Nerd Font";
        size = 11;
      };
      settings = {
        confirm_os_window_close = 0;
        enable_audio_bell = false;
        window_padding_width = 6;
      };
      # Colors generated by Noctalia's kitty template (missing file is ignored by kitty).
      extraConfig = "include themes/noctalia.conf";
    };

    home.packages = with pkgs; [
      hyprpicker # color picker
      playerctl
      pwvucontrol # PipeWire mixer
      wl-clipboard # wl-copy / wl-paste for CLI tools
    ];
  };
}
