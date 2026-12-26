{...}: {
  flake.modules.nixos.desktopWorkstation = {
    lib,
    pkgs,
    ...
  }: {
    fonts.packages = [
      (pkgs.stdenvNoCC.mkDerivation {
        pname = "aptos-fonts";
        version = "4.40";
        src = pkgs.fetchzip {
          url = "https://download.microsoft.com/download/8/6/0/860a94fa-7feb-44ef-ac79-c072d9113d69/Microsoft%20Aptos%20Fonts.zip";
          stripRoot = false;
          hash = "sha256-jkYOP5upe+zMnuQtDLCAcaG1ocbx1iHm1ygW9pqGTig=";
        };
        installPhase = ''
          find $src -iname '*.ttf' -exec install -Dm644 -t $out/share/fonts/truetype {} +
        '';
        meta.license = lib.licenses.unfree;
      })
    ];
  };
}
