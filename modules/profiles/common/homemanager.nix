{inputs, ...}: {
  flake.modules.nixos.common = {...}: {
    imports = [inputs.home-manager.nixosModules.home-manager];
    home-manager = {
      backupFileExtension = "hmbackup";
      useUserPackages = true;
      useGlobalPkgs = true;
    };
  };
  flake.modules.homeManager.common = {osConfig, ...}: {
    home.stateVersion = osConfig.system.stateVersion;
  };
}
