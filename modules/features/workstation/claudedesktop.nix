{inputs, ...}: {
  flake.modules.homeManager.workstation = {pkgs, ...}: {
    home.packages = [
      (pkgs.callPackage inputs.nixpkgs-pr-claude-desktop.outPath {})
    ];
  };
}
