{...}: {
  flake.modules.nixos.serverGateway = {...}: {
    services.nginx = {
      enable = true;
      recommendedTlsSettings = true;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;
      recommendedProxySettings = true;
    };
    security.acme.acceptTerms = true;
    networking.firewall.allowedTCPPorts = [80 443];
  };
}
