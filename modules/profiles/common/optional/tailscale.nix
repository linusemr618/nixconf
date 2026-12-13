{...}: {
  flake.modules.nixos.commonTailscale = {...}: {
    services.tailscale = {
      enable = true;
      disableUpstreamLogging = true;
      extraSetFlags = ["--accept-routes"];
      openFirewall = true;
      useRoutingFeatures = "client";
    };
  };
  #flake.modules.homeManager.tailscale = {...}: {
  #  #home.packages = [pkgs.tailscale];
  #  services.tailscale-systray.enable = true;
  #};
}
