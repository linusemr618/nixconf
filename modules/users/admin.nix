{...}: {
  flake.modules.nixos.userAdmin = {...}: {
    users.users.admin = {
    };
  };
}
