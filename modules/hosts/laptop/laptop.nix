{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
  inherit (config.flake.modules) homeManager;
in {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.hostLaptop];};
  flake.modules.nixos.hostLaptop = {modulesPath, ...}: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
      inputs.nixos-hardware.nixosModules.common-pc-laptop
      inputs.nixos-hardware.nixosModules.common-pc-ssd
      inputs.nixos-hardware.nixosModules.common-cpu-intel

      nixos.linus
      nixos.base
      nixos.baseTailscale
      nixos.desktop
      nixos.desktopGnome
      #nixos.desktopHyprland
      nixos.desktopDev
      nixos.desktopElement
      nixos.desktopExtrapkgs
      nixos.desktopNetworks
      #nixos.desktopOllama
      nixos.desktopProtonvpn
      nixos.desktopVirtualisation
    ];
    home-manager.sharedModules = [homeManager.hostLaptop];
    networking.hostName = "laptop";
    boot = {
      binfmt.emulatedSystems = ["aarch64-linux"];
      initrd.availableKernelModules = ["xhci_pci" "nvme"];
      kernelModules = ["kvm-intel"];
      kernelParams = ["resume_offset=11168313" "softlockup_panic=1" "hardlockup_panic=1"]; #"i915.enable_psr=0" # btrfs inspect-internal map-swapfile -r /.swap/swapfile
      kernel.sysctl."kernel.sysrq" = 1;
      resumeDevice = "/dev/mapper/crypted";
      zswap.enable = true;
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
    };
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.05";
  };
}
