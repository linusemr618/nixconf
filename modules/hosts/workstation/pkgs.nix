{...}: {
  flake.modules.nixos.host-workstation = {pkgs, ...}: {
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
    environment.systemPackages = [pkgs.aircrack-ng];
    #programs.devenv.enable = true; # TODO uncomment when fixed
  };
  flake.modules.homeManager.host-workstation = {pkgs, ...}: {
    home.packages = with pkgs; [
      alejandra
      android-tools
      cargo
      gcc
      gh
      hping
      nixd
      nixfmt
      nixpkgs-reviewFull
      (python3.withPackages (ps: [ps.tkinter]))

      claude-code
      deckcraft
      ffmpeg-full
      gnome-boxes
      jellyfin-desktop
      pdfcraft
      plex-desktop
      spotify
      vlc
      wordcraft

      #wineWow64Packages.waylandFull
      #winetricks
    ];
  };
}
