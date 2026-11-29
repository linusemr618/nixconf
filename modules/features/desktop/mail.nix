{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktopMail = {...}: {home-manager.sharedModules = [homeManager.desktopMail];};
  flake.modules.homeManager.desktop = {pkgs, ...}: {
    home.packages = [pkgs.geary];
    services.protonmail-bridge.enable = true;

    dconf.settings."org/gnome/Geary".run-in-background = true;
  };
}
