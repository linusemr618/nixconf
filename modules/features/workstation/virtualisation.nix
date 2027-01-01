{...}: {
  flake.modules.nixos.workstation = {config, ...}: {
    virtualisation = {
      docker = {
        enable = true;
        # rootless = {
        #   enable = true;
        #   setSocketVariable = true;
        # };
      };
      libvirtd = {
        enable = true;
        qemu.swtpm.enable = true;
      };
      spiceUSBRedirection.enable = true;
    };
    users.users.${config.primaryUser}.extraGroups = ["docker" "libvirtd"];
  };

  flake.modules.homeManager.workstation = {pkgs, ...}: {
    home.packages = [pkgs.gnome-boxes];
  };
}
