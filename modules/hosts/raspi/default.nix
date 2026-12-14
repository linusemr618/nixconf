{
  config,
  inputs,
  ...
}: let
  inherit (config.flake) nixosConfigurations;
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.raspi = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.hostRaspi];};
  flake.modules.nixos.hostRaspi = {
    lib,
    modulesPath,
    ...
  }: {
    imports =
      [
        (modulesPath + "/installer/sd-card/sd-image-aarch64.nix")
        inputs.nixos-hardware.nixosModules.raspberry-pi-5
      ]
      ++ (with nixos; [
        userNixos
        base
        server
        serverGateway
      ]);
    boot.supportedFilesystems.zfs = lib.mkForce false;
    hardware.raspberry-pi.firmware.uboot.enable = true;
    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.05";
  };

  perSystem = {...}: {
    packages.raspi = nixosConfigurations.raspi.config.system.build.sdImage;
  };
}
