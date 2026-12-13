{...}: {
  flake.modules.nixos.vmware = {config, ...}: {
    virtualisation.vmware.host = {
      enable = true;
      extraConfig = ''
        # Allow unsupported device's OpenGL and Vulkan acceleration for guest vGPU
        mks.gl.allowUnsupportedDrivers = "TRUE"
        mks.vk.allowUnsupportedDevices = "TRUE"
      '';
    };
    users.users.${config.my.user.name}.extraGroups = ["vmware"];
  };
}
