# Hyprland window / layer / workspace rules.
{...}: {
  flake.modules.homeManager.desktopHyprland = {lib, ...}: {
    wayland.windowManager.hyprland.settings = {
      # Keep 1-5 around so the Noctalia workspace widget always shows them.
      workspace_rule = map (i: {
        workspace = toString i;
        persistent = true;
      }) (lib.range 1 5);

      window_rule = [
        {
          # Apps should not maximize themselves.
          name = "suppress-maximize-events";
          match.class = ".*";
          suppress_event = "maximize";
        }
        {
          # Don't let the screen idle-lock while watching fullscreen video etc.
          name = "idle-inhibit-fullscreen";
          match.class = ".*";
          idle_inhibit = "fullscreen";
        }
        {
          # Fix dragging issues with XWayland.
          name = "fix-xwayland-drags";
          match = {
            class = "^$";
            title = "^$";
            xwayland = true;
            float = true;
            fullscreen = false;
            pin = false;
          };
          no_focus = true;
        }
        {
          name = "noctalia-settings";
          match.class = "^dev\\.noctalia\\.Noctalia$";
          float = true;
          size = "monitor_w*0.5625 monitor_h*0.85";
          center = true;
        }
        {
          name = "float-utilities";
          match.class = "^(com\\.saivert\\.pwvucontrol|org\\.gnome\\.Calculator|nm-connection-editor|org\\.gnome\\.Settings|xdg-desktop-portal-gtk|hyprland-share-picker)$";
          float = true;
          center = true;
        }
        {
          name = "picture-in-picture";
          match.title = "^(Picture-in-Picture|Bild-im-Bild)$";
          float = true;
          pin = true;
          keep_aspect_ratio = true;
          size = "monitor_w*0.3 monitor_h*0.3";
          move = "monitor_w*0.69 monitor_h*0.68";
        }
      ];

      layer_rule = let
        noctalia = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
      in [
        {
          # Noctalia animates itself.
          name = "noctalia-no-anim";
          match.namespace = noctalia;
          no_anim = true;
        }
        {
          name = "noctalia-blur";
          match.namespace = noctalia;
          blur = true;
          blur_popups = true;
          ignore_alpha = 0.5;
        }
      ];
    };
  };
}
