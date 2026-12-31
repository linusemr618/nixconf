{...}: {
  flake.modules.nixos.host-workstation = {...}: {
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
  };
}
