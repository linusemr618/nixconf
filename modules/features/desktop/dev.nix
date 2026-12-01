{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktopDev = {pkgs, ...}: {
    home-manager.sharedModules = [homeManager.desktopDev];
    environment.systemPackages = [pkgs.aircrack-ng];
    programs.devenv.enable = true;
  };

  flake.modules.homeManager.desktopDev = {pkgs, ...}: {
    home.packages = with pkgs; [
      alejandra
      android-tools
      cargo
      gcc
      gh
      hping
      nixd
      nixfmt
      nixpkgs-reviewFull
      (python3.withPackages (ps: [ps.tkinter]))
    ];
  };
}
