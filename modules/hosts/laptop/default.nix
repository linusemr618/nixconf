{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {modules = [nixos.hostLaptop];};
  flake.modules.nixos.hostLaptop = {modulesPath, ...}: {
    imports =
      [
        (modulesPath + "/installer/scan/not-detected.nix")
        inputs.nixos-hardware.nixosModules.common-pc-laptop
        inputs.nixos-hardware.nixosModules.common-pc-laptop-ssd
        inputs.nixos-hardware.nixosModules.common-cpu-intel
        inputs.nixos-hardware.nixosModules.common-gpu-intel
      ]
      ++ (with nixos; [
        userLinus
        base
        desktop
        desktopGnome
        desktopWorkstation
        #serverBackend
        #serverGateway
      ]);
    networking.hostName = "laptop";
    boot = {
      binfmt.emulatedSystems = ["aarch64-linux"];
      initrd.availableKernelModules = ["xhci_pci" "nvme"];
      kernelModules = ["kvm-intel"];
      kernelParams = ["resume_offset=11168313"]; # btrfs inspect-internal map-swapfile -r /.swap/swapfile
      resumeDevice = "/dev/mapper/crypted";
      zswap.enable = true;
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
    };
    hardware.enableRedistributableFirmware = true;
    #powerManagement.cpufreq.max = 3525000;
    #systemd.tmpfiles.rules = ["w /sys/devices/system/cpu/intel_pstate/max_perf_pct - - - - 75"];
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.05";
  };
}
