{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.desktopExtrapkgs = {...}: {
    home-manager.sharedModules = [homeManager.desktopExtrapkgs];
    #   programs.appimage = {
    #     enable = true;
    #     binfmt = true;
    #     package = pkgs.appimage-run.override {
    #       extraPkgs = pkgs: [
    #         pkgs.libxshmfence
    #       ];
    #     };
    #   };
    #   services.flatpak.enable = true;
  };
  flake.modules.homeManager.desktopExtrapkgs = {pkgs, ...}: let
    proton-drive-cli-mod =
      (pkgs.proton-drive-cli.override {
        bun = pkgs.callPackage inputs.nixpkgs-pr-bun.outPath {};
      }).overrideAttrs (old: {
        passthru.nodeModules = old.passthru.nodeModules.overrideAttrs {
          buildPhase = ''
            runHook preBuild
            bun install --force --no-progress --production \
                        --frozen-lockfile --ignore-scripts \
                        --os="*" --cpu="*" --libc="*" --linker=isolated
            runHook postBuild
          '';
        };
      });
  in {
    home.packages = with pkgs; [
      claude-code
      (pkgs.callPackage inputs.nixpkgs-pr-claude-desktop.outPath {})
      deckcraft
      ffmpeg-full
      #fractal
      gnome-boxes
      #jetbrains.pycharm
      #libreoffice
      plex-desktop
      #(pkgs.callPackage inputs.nixpkgs-pr-proton-drive-cli.outPath {})
      proton-drive-cli-mod
      spotify
      #wineWow64Packages.waylandFull
      #winetricks
      wordcraft
    ];
  };
}
