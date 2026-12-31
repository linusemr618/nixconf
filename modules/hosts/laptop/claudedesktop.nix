{inputs, ...}: {
  flake.modules.homeManager.host-laptop = {pkgs, ...}: {
    home.packages = [
      (pkgs.callPackage inputs.nixpkgs-pr-claude-desktop.outPath {})
    ];
  };
}
