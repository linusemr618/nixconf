{
  config,
  inputs,
  lib,
  ...
}: {
  flake.modules.nixos = lib.mkMerge [
    (lib.mapAttrs (name: module: {
        lib,
        options,
        ...
      }: {
        config = lib.optionalAttrs (options ? home-manager) (
          if lib.hasPrefix "user" name
          then {home-manager.users.${lib.toLower (lib.removePrefix "user" name)}.imports = [module];}
          else {home-manager.sharedModules = [module];}
        );
      })
      config.flake.modules.homeManager)
    {
      desktop = {...}: {
        imports = [inputs.home-manager.nixosModules.home-manager];
        home-manager = {
          backupFileExtension = "hmbackup";
          useUserPackages = true;
          useGlobalPkgs = true;
        };
        # Home Manager doesn't manage the shell, so load its sessionVariables (e.g. EDITOR) for every shell
        environment.extraInit = ''
          hmVars=/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh
          [ -e "$hmVars" ] && . "$hmVars"
          unset hmVars
        '';
      };
    }
  ];
  flake.modules.homeManager.desktop = {osConfig, ...}: {
    home.stateVersion = osConfig.system.stateVersion;
  };
}
