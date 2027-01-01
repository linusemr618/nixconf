{inputs, ...}: {
  flake.modules.nixos.workstation = {...}: {
    imports = [inputs.nixpkgs-pr-proton-vpn.outPath];
    programs.proton-vpn.gui.enable = true;
  };
}
