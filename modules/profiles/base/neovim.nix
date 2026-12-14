{...}: {
  flake.modules.nixos.base = {...}: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      # plugins = with pkgs.vimPlugins; [
      #   nvim-colorizer-lua
      #   nvim-tree-lua
      #   nvim-treesitter.withAllGrammars
      #   vim-startify
      # ];
      viAlias = true;
      vimAlias = true;
    };
  };
}
