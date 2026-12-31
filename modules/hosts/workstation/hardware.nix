# Patched firmware ACPI tables, loaded from the initrd (no BIOS updates exist).
# acpi/*.dsl are `iasl -d` dumps of the original tables with small fixes, each
# marked "local fix". The kernel only swaps in a table whose OEM revision is
# higher than the firmware's, so bump it on every change.
# - SSDT2 (DptfTabl): EC has no TSR5/CFSP fields -> SEN5 off, no fan speed read
# - SSDT10 (xh_tudd4): drop HS06/HS07 links to nonexistent Type-C CR03/CR04
{inputs, ...}: {
  flake.modules.nixos.host-workstation = {
    modulesPath,
    pkgs,
    ...
  }: let
    acpiOverride =
      pkgs.runCommand "acpi-override.cpio" {nativeBuildInputs = [pkgs.acpica-tools pkgs.cpio];} ''
        mkdir -p kernel/firmware/acpi
        for f in ${./_acpi}/*.dsl; do
          iasl -p kernel/firmware/acpi/$(basename "$f" .dsl) "$f"
        done
        find kernel | sort | cpio --reproducible -R +0:+0 -H newc -o > $out
      '';
  in {
    imports = with inputs.nixos-hardware.nixosModules; [
      (modulesPath + "/installer/scan/not-detected.nix")
      common-pc-laptop
      common-pc-laptop-ssd
      common-cpu-intel
      common-gpu-intel
    ];
    boot = {
      kernelModules = ["kvm-intel"];
      kernelParams = ["resume_offset=11168313"]; # btrfs inspect-internal map-swapfile -r /.swap/swapfile
      resumeDevice = "/dev/mapper/crypted";
      zswap.enable = true;
      initrd = {
        availableKernelModules = ["xhci_pci" "nvme"];
        prepend = ["${acpiOverride}"];
      };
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
