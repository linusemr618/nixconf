{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
  inherit (config.flake) nixosConfigurations;
in {
  flake.nixosConfigurations.iso = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.hostIso];};
  flake.modules.nixos.hostIso = {
    lib,
    modulesPath,
    ...
  }: {
    networking.hostName = "iso";
    imports =
      [(modulesPath + "/installer/cd-dvd/installation-cd-graphical-base.nix")]
      ++ (with nixos; [
        common
        desktop
        desktopGnome
      ]);
    boot.supportedFilesystems.zfs = lib.mkForce false;
    isoImage.squashfsCompression = "zstd -Xcompression-level 6";
    home-manager.users.nixos = {};
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.05";
  };

  perSystem = {...}: {
    packages.iso = nixosConfigurations.iso.config.system.build.isoImage;
  };
}
