{...}: {
  flake.modules.nixos.host-laptop = {config, ...}: {
    services.tailscale = {
      enable = true;
      disableUpstreamLogging = true;
      extraSetFlags = ["--accept-routes" "--operator=${config.primaryUser}"];
      openFirewall = true;
      useRoutingFeatures = "client";
    };
  };
}
