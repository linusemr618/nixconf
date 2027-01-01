{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.homeserver = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-homeserver];};
  flake.modules.nixos.host-homeserver = {...}: {
    imports = with nixos; [
      user-nixos
      base
      server
      physical
    ];
    networking.hostName = "homeserver";
  };
}
