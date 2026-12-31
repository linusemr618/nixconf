{
  config,
  inputs,
  ...
}: let
  inherit (config.flake) nixosConfigurations;
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.iso = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-iso];};
  flake.modules.nixos.host-iso = {
    lib,
    modulesPath,
    ...
  }: {
    imports = with nixos; [
      (modulesPath + "/installer/cd-dvd/installation-cd-graphical-base.nix")
      base
      desktop
      gnome
    ];
    networking.hostName = "iso";
    system.stateVersion = "26.05";
    boot.supportedFilesystems.zfs = lib.mkForce false;
    isoImage.squashfsCompression = "zstd -Xcompression-level 6";
    nixpkgs.hostPlatform = "x86_64-linux";
  };

  perSystem = {...}: {
    packages.iso = nixosConfigurations.iso.config.system.build.isoImage;
  };
}
