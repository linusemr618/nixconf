{inputs, ...}: {
  flake.modules.homeManager.desktopWorkstation = {pkgs, ...}: {
    home.packages = [
      (pkgs.callPackage inputs.nixpkgs-pr-claude-desktop.outPath {})
    ];
  };
}
