{...}: {
  flake.modules.nixos.host-laptop = {...}: {
    services.tailscale = {
      enable = true;
      disableUpstreamLogging = true;
      extraSetFlags = ["--accept-routes"];
      openFirewall = true;
      useRoutingFeatures = "client";
    };
  };
}
