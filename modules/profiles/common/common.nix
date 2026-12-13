{config, ...}: let
  inherit (config.flake.modules) homeManager;
in {
  flake.modules.nixos.common = {...}: {
    home-manager.sharedModules = [homeManager.common];

    boot.tmp.cleanOnBoot = true;
    hardware.enableAllFirmware = true;
    services.fwupd.enable = true;

    time.timeZone = "Europe/Dublin";
    i18n = {
      defaultLocale = "en_US.UTF-8";
      extraLocaleSettings = {
        LC_ADDRESS = "de_DE.UTF-8";
        LC_IDENTIFICATION = "de_DE.UTF-8";
        LC_MEASUREMENT = "de_DE.UTF-8";
        LC_MONETARY = "de_DE.UTF-8";
        LC_NAME = "de_DE.UTF-8";
        LC_NUMERIC = "de_DE.UTF-8";
        LC_PAPER = "de_DE.UTF-8";
        LC_TELEPHONE = "de_DE.UTF-8";
        LC_TIME = "de_DE.UTF-8";
      };
    };
    console.keyMap = "de";
    services.xserver.xkb.layout = "de";

    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
    # services.openssh.enable = true;
  };
}
