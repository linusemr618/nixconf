{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktopDev = {pkgs, ...}: {
    home-manager.sharedModules = [homeManager.desktopDev];
    environment.systemPackages = [pkgs.aircrack-ng];
  };

  flake.modules.homeManager.desktopDev = {pkgs, ...}: {
    home.packages = with pkgs; [
      alejandra
      android-tools
      devenv
      gcc
      gh
      hping
      nil
      nixd
      nixfmt
      nixpkgs-reviewFull
      (python3.withPackages (ps: [ps.tkinter]))
    ];

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
