{
  inputs,
  self,
  ...
}: {
  flake.modules.nixos.common = {
    config,
    pkgs,
    ...
  }: {
    imports = [inputs.sops-nix.nixosModules.sops];
    environment.systemPackages = with pkgs; [
      age
      sops
      ssh-to-age
    ];
    sops = {
      defaultSopsFile = self + "/secrets/secrets.yaml";
      validateSopsFiles = builtins.pathExists (self + "/secrets/secrets.yaml") && builtins.pathExists (self + "/secrets/hosts/${config.networking.hostName}.yaml");
      age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];
    };
  };

  flake.modules.homeManager.common = {config, ...}: {
    imports = [inputs.sops-nix.homeManagerModules.sops];
    sops = {
      defaultSopsFile = self + "/secrets/users/${config.home.username}.yaml";
      validateSopsFiles = builtins.pathExists (inputs.self + "/secrets/users/${config.home.username}.yaml");
      age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    };
  };
}
