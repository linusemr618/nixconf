{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.gateway = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.host-gateway];};
  flake.modules.nixos.host-gateway = {...}: {
    imports = with nixos; [
      user-nixos
      base
      server
    ];
    networking.hostName = "gateway";
  };
}
