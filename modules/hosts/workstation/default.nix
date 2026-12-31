{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.workstation = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-workstation];};
  flake.modules.nixos.host-workstation = {...}: {
    imports = with nixos; [
      user-linus
      user-linus-workstation

      base
      desktop
      gnome
    ];
    networking.hostName = "workstation";
    boot.binfmt.emulatedSystems = ["aarch64-linux"];
  };
}
