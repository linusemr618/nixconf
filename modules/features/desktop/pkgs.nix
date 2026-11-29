{...}: {
  flake.modules.nixos.desktop = {pkgs, ...}: {
    environment.systemPackages = [pkgs.gparted];
    fonts.packages = [pkgs.corefonts];
  };

  flake.modules.homeManager.desktop = {pkgs, ...}: {
    home.packages = with pkgs; [
      dconf-editor
      sqlitebrowser
      vlc
    ];
  };
}
