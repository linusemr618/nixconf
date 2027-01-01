{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-laptop];};
  flake.modules.nixos.host-laptop = {...}: {
    imports = with nixos; [
      user-linus
      user-linus-laptop

      base
      gnome
      graphical
      physical
      workstation
    ];
    primaryUser = "linus";
    networking.hostName = "laptop";
    boot.binfmt.emulatedSystems = ["aarch64-linux"];
  };
}
