{...}: {
  flake.modules.nixos.common = {...}: {
    networking = {
      nftables.enable = true;
      #networkmanager.enable = true;
    };
  };
}
