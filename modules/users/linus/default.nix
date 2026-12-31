{self, ...}: {
  flake.modules.nixos.user-linus = {config, ...}: {
    sops.secrets."password" = {
      neededForUsers = true;
      sopsFile = self + "/secrets/users/linus.yaml";
    };
    users.users.linus = {
      isNormalUser = true;
      #uid = 1000;
      description = "Linus Emmerich";
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
      hashedPasswordFile = config.sops.secrets."password".path;
    };

    programs.nh.flake = config.users.users.linus.home + "/nixconf";
  };

  flake.modules.homeManager.user-linus = {...}: {
    programs.git = {
      enable = true;
      settings.user = {
        name = "Linus Emmerich";
        email = "emmerichlinus@gmail.com";
      };
    };
  };
}
