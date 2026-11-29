{lib, ...}: {
  options.meta.users = lib.mkOption {
    type = lib.types.submodule {
      options = {
        fullName = lib.mkOption {type = lib.types.str;};
        email = lib.mkOption {type = lib.types.str;};
        uid = lib.mkOption {type = lib.types.int;};
        sshKeys = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
        };
        admin = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
      };
    };
  };
}
