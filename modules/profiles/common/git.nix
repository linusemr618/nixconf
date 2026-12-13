{...}: {
  flake.modules.nixos.common = {...}: {
    programs.git = {
      enable = true;
      lfs.enable = true;
      config = {
        init.defaultBranch = "main";
        pull.rebase = "false";
        core.autocrlf = "input";
      };
    };
  };
}
