{self, ...}: {
  flake.modules.nixos.userNixos = {config, ...}: {
    sops.secrets."password" = {
      neededForUsers = true;
      sopsFile = self + "/secrets/users/nixos.yaml";
    };
    users.users.nixos = {
      isNormalUser = true;
      extraGroups = ["wheel" "networkmanager"];
      hashedPasswordFile = config.sops.secrets."password".path;
    };
  };
}
