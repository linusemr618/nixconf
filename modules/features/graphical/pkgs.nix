{...}: {
  flake.modules.nixos.graphical = {pkgs, ...}: {
    environment.systemPackages = [pkgs.gparted];
    fonts.packages = [pkgs.corefonts];
  };
}
