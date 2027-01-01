{inputs, ...}: {
  flake.modules.nixos.graphical = {...}: {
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

  flake.modules.homeManager.graphical = {osConfig, ...}: {
    home.stateVersion = osConfig.system.stateVersion;
  };
}
