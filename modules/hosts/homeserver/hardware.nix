{inputs, ...}: {
  flake.modules.nixos.host-homeserver = {...}: {
    imports = with inputs.nixos-hardware.nixosModules; [
      common-pc
      common-pc-ssd
    ];
    system.stateVersion = "26.11";
  };
}
