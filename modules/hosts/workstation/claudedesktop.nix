{inputs, ...}: {
  flake.modules.homeManager.host-workstation = {pkgs, ...}: {
    home.packages = [
      (pkgs.callPackage inputs.nixpkgs-pr-claude-desktop.outPath {})
    ];
  };
}
