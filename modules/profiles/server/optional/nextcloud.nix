{...}: {
  flake.modules.nixos.serverNextcloud = {...}: {
    services.nextcloud = {
      enable = true;
      hostName = "cloud.localhost";
    };
  };
}
