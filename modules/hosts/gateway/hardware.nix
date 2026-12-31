{
  config,
  inputs,
  ...
}: let
  inherit (config.flake) nixosConfigurations;
  inherit (config.flake.modules) nixos;
in {
  # Uses nixos-raspberrypi's pinned nixpkgs so the RPi kernel comes from its binary cache
  flake.nixosConfigurations.gateway = inputs.nixos-raspberrypi.lib.nixosSystem {modules = [nixos.host-gateway];};
  flake.modules.nixos.host-gateway = {lib, ...}: {
    imports = with inputs.nixos-raspberrypi.nixosModules; [
      raspberry-pi-5.base
      sd-image
    ];
    boot.supportedFilesystems.zfs = lib.mkForce false;
    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.11";
  };

  perSystem = {...}: {
    packages.gateway = nixosConfigurations.gateway.config.system.build.sdImage;
  };
}
