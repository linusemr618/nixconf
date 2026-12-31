{config, ...}: let
  inherit (config) meta;
in {
  flake.modules.nixos.host-homeserver = {
    config,
    pkgs,
    ...
  }: {
    services.nextcloud = {
      enable = true;
      config.dbtype = "pgsql";
      configureRedis = true;
      database.createLocally = true;
      hostName = "cloud.${meta.network.domain}";
      #https = true;
      package = pkgs.nextcloud35;
      secretFile = config.sops.secrets."nextcloud/";
      extraApps = {
        inherit
          (config.services.nextcloud.package.packages.apps)
          calendar
          contacts
          notes
          tasks
          ;
      };
      settings = {
        maintenance_window_start = 1;
        default_phone_region = "DE";
        log_type = "systemd";
        serverid = 0;
      };
    };
    # services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
    #   enableACME = true;
    #   forceSSL = true;
    # };
  };
}
