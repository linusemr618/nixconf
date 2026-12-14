{...}: {
  flake.modules.nixos.desktopWorkstation = {...}: {
    services.tailscale = {
      enable = true;
      disableUpstreamLogging = true;
      extraSetFlags = ["--accept-routes"];
      openFirewall = true;
      useRoutingFeatures = "client";
    };
  };
}
