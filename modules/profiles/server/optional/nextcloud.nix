{config, ...}: let
  inherit (config) meta;
in {
  flake.modules.nixos.serverNextcloud = {pkgs, ...}: {
    services.nextcloud = {
      enable = true;
      hostName = "cloud.${meta.domain}";
      package = pkgs.nextcloud35;
      #https = true;
      configureRedis = true;
      database.createLocally = true;
      config.dbtype = "pgsql";
    };
    services.nginx.virtualHosts."cloud.${meta.domain}" = {
      #enableACME = true;
      #forceSSL = true;
    };
  };
}
