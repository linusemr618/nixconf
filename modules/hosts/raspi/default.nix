{
  config,
  inputs,
  ...
}: let
  inherit (config.flake) nixosConfigurations;
  inherit (config.flake.modules) nixos;
in {
  # Uses nixos-raspberrypi's pinned nixpkgs so the RPi kernel comes from its binary cache
  flake.nixosConfigurations.raspi = inputs.nixos-raspberrypi.lib.nixosSystem {modules = [nixos.hostRaspi];};
  flake.modules.nixos.hostRaspi = {lib, ...}: {
    imports =
      (with inputs.nixos-raspberrypi.nixosModules; [
        raspberry-pi-5.base
        sd-image
      ])
      ++ (with nixos; [
        userNixos
        base
        server
        serverGateway
      ]);
    boot.supportedFilesystems.zfs = lib.mkForce false;
    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.05";
  };

  perSystem = {...}: {
    packages.raspi = nixosConfigurations.raspi.config.system.build.sdImage;
  };
}
