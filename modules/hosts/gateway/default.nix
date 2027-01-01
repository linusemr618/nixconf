{config, ...}: let
  inherit (config.flake.modules) nixos;
in {
  flake.modules.nixos.host-gateway = {...}: {
    imports = with nixos; [
      user-nixos
      base
      server
    ];
    networking.hostName = "gateway";
  };
}
