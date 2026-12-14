{config, ...}: let
  inherit (config) meta;
in {
  flake.modules.nixos.serverBackend = {
    #config,
    pkgs,
    ...
  }: {
    services.nextcloud = {
      enable = true;
      hostName = "cloud.${meta.domain}";
      package = pkgs.nextcloud35;
      #https = true;
      configureRedis = true;
      database.createLocally = true;
      config.dbtype = "pgsql";
    };
    # services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
    #   enableACME = true;
    #   forceSSL = true;
    # };
  };
}
