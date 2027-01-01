{...}: {
  flake.modules.nixos.gnome = {pkgs, ...}: {
    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
    };
    environment.systemPackages = [pkgs.nautilus-python];
  };

  flake.modules.homeManager.gnome = {pkgs, ...}: {
    programs.gnome-shell.enable = true;
    home.packages = with pkgs; [
      dconf-editor
      gnome-firmware
      gnome-network-displays
      gnome-tweaks
    ];
  };
}
