{...}: {
  flake.modules.nixos.base = {lib, ...}: {
    options.my.user = {
      name = lib.mkOption {
        type = lib.types.str;
        default = "linus";
      };
      description = lib.mkOption {
        type = lib.types.str;
        default = "Linus Emmerich";
      };
    };
  };
}
