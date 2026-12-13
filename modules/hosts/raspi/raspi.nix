{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
  inherit (config.flake) nixosConfigurations;
in {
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
        common
        commonTailscale
        commonSopsNix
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
