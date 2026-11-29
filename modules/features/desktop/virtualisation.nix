{...}: {
  flake.modules.nixos.desktopVirtualisation = {...}: {
    virtualisation = {
      docker.rootless = {
        enable = true;
        setSocketVariable = true;
      };
      libvirtd = {
        enable = true;
        qemu.swtpm.enable = true;
      };
      spiceUSBRedirection.enable = true;
    };
  };
}
