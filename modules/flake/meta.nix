{lib, ...}: {
  options.meta.network = {
    domain = lib.mkOption {type = lib.types.str;};
    lan = {
      cidr = lib.mkOption {type = lib.types.str;};
      ip = {
        gateway = lib.mkOption {type = lib.types.str;};
        backend = lib.mkOption {type = lib.types.str;};
      };
    };
  };

  config.meta.network = {
    domain = "localhost";
    lan = {
      cidr = "127.0.0.0/24";
      ip = {
        gateway = "127.0.0.1";
        backend = "127.0.0.1";
      };
    };
  };
}
