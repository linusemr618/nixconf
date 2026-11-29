{inputs, ...}: {
  flake.modules.nixos.desktopProtonvpn = {...}: {
    imports = ["${inputs.nixpkgs-pr-proton-vpn}/nixos/modules/programs/proton-vpn.nix"];
    programs.proton-vpn.gui.enable = true;
  };
}
