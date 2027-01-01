{...}: {
  flake.modules.nixos.base = {lib, ...}: {
    options.primaryUser = lib.mkOption {type = lib.types.str;};
  };
}
