{...}: {
  flake.modules.nixos.common = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      disko
      file
      htop
      lm_sensors
      man-pages
      net-tools
      unzip
      usbutils
      wget
    ];
  };
}
