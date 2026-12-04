{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixpkgs-pr-bun.url = "file+https://raw.githubusercontent.com/NixOS/nixpkgs/refs/pull/592725/head/pkgs/by-name/bu/bun/package.nix";
    nixpkgs-pr-bun.flake = false;
    nixpkgs-pr-claude-desktop.url = "file+https://raw.githubusercontent.com/NixOS/nixpkgs/refs/pull/537215/head/pkgs/by-name/cl/claude-desktop/package.nix";
    nixpkgs-pr-claude-desktop.flake = false;
    # nixpkgs-pr-proton-drive-cli.url = "file+https://raw.githubusercontent.com/NixOS/nixpkgs/refs/pull/582801/head/pkgs/by-name/pr/proton-drive-cli/package.nix";
    # nixpkgs-pr-proton-drive-cli.flake = false;
    nixpkgs-pr-proton-vpn.url = "file+https://raw.githubusercontent.com/NixOS/nixpkgs/refs/pull/589141/head/nixos/modules/programs/proton-vpn.nix";
    nixpkgs-pr-proton-vpn.flake = false;

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    import-tree.url = "github:denful/import-tree";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:nixos/nixos-hardware";
    nixos-hardware.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.home-manager.follows = "home-manager";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
  };

  # nixConfig = {
  #   extra-substituters = ["https://nix-community.cachix.org"];
  #   extra-trusted-public-keys = ["nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="];
  # };

  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
