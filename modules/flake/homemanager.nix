{
  config,
  lib,
  ...
}: {
  flake.modules.nixos =
    lib.mapAttrs (name: module: let
      user = builtins.match "user-([^-]+)(-.*)?" name;
    in
      {
        lib,
        options,
        ...
      }: {
        config = lib.optionalAttrs (options ? home-manager) {
          home-manager =
            if user != null
            then {users.${lib.head user} = module;}
            else {sharedModules = [module];};
        };
      })
    config.flake.modules.homeManager;
}
