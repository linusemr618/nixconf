{lib, ...}: {
  options.meta = {
    domain = lib.mkOption {
      type = lib.types.str;
      default = "localhost";
    };
    lan = {
      cidr = lib.mkOption {
        type = lib.types.str;
        default = "192.168.69.20/24";
      };
    };
  };
}
