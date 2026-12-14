{inputs, ...}: {
  flake.modules.nixos.desktopWorkstation = {...}: {
    imports = [inputs.nixpkgs-pr-proton-vpn.outPath];
    programs.proton-vpn.gui.enable = true;
  };
}
