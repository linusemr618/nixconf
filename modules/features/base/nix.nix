{inputs, ...}: {
  flake.modules.nixos.base = {
    config,
    lib,
    ...
  }: {
    imports = [inputs.nix-index-database.nixosModules.default];

    nixpkgs.config.allowUnfree = true;
    nix = {
      channel.enable = false;
      settings = {
        auto-optimise-store = true;
        experimental-features = [
          "flakes"
          "nix-command"
        ];
        nix-path = config.nix.nixPath;
        substituters = [
          "https://nix-community.cachix.org"
          "https://nixos-raspberrypi.cachix.org"
        ];
        trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
        ];
        trusted-users = ["@wheel"];
        warn-dirty = false;
      };
    };

    programs.nix-ld.enable = true;
    programs.nix-index-database.comma.enable = true;
    environment.sessionVariables = {COMMA_CACHING = 1;};
    programs.nh = {
      enable = true;
      flake = lib.mkDefault "/etc/nixconf";
      clean = {
        enable = true;
        extraArgs = "--keep-since 2d --keep 10";
        dates = "daily";
      };
    };
  };
}
