{inputs, ...}: {
  flake.modules.nixos.physical = {modulesPath, ...}: {
    imports = with inputs.nixos-hardware.nixosModules; [
      (modulesPath + "/installer/scan/not-detected.nix")
      common-cpu-intel
      common-gpu-intel
    ];
    boot = {
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
      kernelModules = ["kvm-intel"];
      initrd.availableKernelModules = ["xhci_pci" "nvme"];
      zswap.enable = true;
    };
    services.fwupd.enable = true;
    nixpkgs.hostPlatform = "x86_64-linux";
  };
}
