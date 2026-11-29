{inputs, ...}: {
  flake.modules.nixos.base = {...}: {
    imports = [inputs.home-manager.nixosModules.home-manager];
    home-manager = {
      backupFileExtension = "hmbackup";
      useUserPackages = true;
      useGlobalPkgs = true;
    };
  };
  flake.modules.homeManager.base = {osConfig, ...}: {
    home.stateVersion = osConfig.system.stateVersion;
  };
}
