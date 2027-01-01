{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.pc = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-pc];};
  flake.modules.nixos.host-pc = {...}: {
    imports = with nixos; [
      user-linus

      base
      gnome
      graphical
      physical
      workstation
    ];
    primaryUser = "linus";
    networking.hostName = "pc";
  };
}
