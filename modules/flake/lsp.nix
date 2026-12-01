{
  config,
  inputs,
  lib,
  ...
}: let
  eval = inputs.nixpkgs.lib.nixosSystem {modules = lib.attrValues config.flake.modules.nixos ++ [{nixpkgs.hostPlatform = "x86_64-linux";}];};
in {
  debug = true;
  flake.lsp = {
    nixos = eval.options;
    home-manager = eval.options.home-manager.users.type.getSubOptions [];
  };
}
