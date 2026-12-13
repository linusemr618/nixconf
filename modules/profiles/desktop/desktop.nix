{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktop = {
    lib,
    pkgs,
    ...
  }: {
    home-manager.sharedModules = [homeManager.desktop];
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    environment.sessionVariables.NIXOS_OZONE_WL = 1;
    security.rtkit.enable = true;
    services = {
      avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };
      printing.enable = true;
    };
  };

  flake.modules.homeManager.desktop = {...}: {
    xdg = {
      enable = true;
      autostart.enable = true;
      userDirs = {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;
      };
    };
  };
}
