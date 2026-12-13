{lib, ...}: {
  options.meta = {
    domain = lib.mkOption {
      type = lib.types.str;
      default = "kaffeekanne.org";
    };
  };
}
