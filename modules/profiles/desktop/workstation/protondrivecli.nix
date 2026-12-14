{...}: {
  flake.modules.homeManager.desktopWorkstation = {pkgs, ...}: {
    home.packages = [
      (pkgs.proton-drive-cli.overrideAttrs (old: {
        passthru.nodeModules = old.passthru.nodeModules.overrideAttrs {
          buildPhase = ''
            runHook preBuild
            bun install --force --no-progress --production \
                        --frozen-lockfile --ignore-scripts \
                        --os="*" --cpu="*" --libc="*" --linker=isolated
            runHook postBuild
          '';
        };
      }))
    ];
  };
}
