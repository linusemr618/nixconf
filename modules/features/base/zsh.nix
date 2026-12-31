{...}: {
  flake.modules.nixos.base = {pkgs, ...}: {
    users.defaultUserShell = pkgs.zsh;
    programs = {
      #atuin.enable = true;
      direnv.enable = true;
      starship.enable = true;
      #television.enable = true; # TODO uncomment when fixed
      zoxide.enable = true;
      zsh = {
        enable = true;
        enableBashCompletion = true;
        enableGlobalCompInit = false;
        syntaxHighlighting.enable = true;
        vteIntegration = true;
        autosuggestions.enable = true;
        setOptions = ["HIST_FCNTL_LOCK" "HIST_FIND_NO_DUPS" "HIST_IGNORE_ALL_DUPS" "HIST_REDUCE_BLANKS" "HIST_SAVE_NO_DUPS"];
        ohMyZsh = {
          enable = true;
          plugins = ["colored-man-pages" "extract" "git" "history-substring-search" "sudo"];
        };

        shellAliases = {
          gu = "git add -A && git commit -m \"update $(date -u --iso-8601=seconds)\" && git pull --rebase && git push";
          nos = "git -C \"$NH_FLAKE\" add -N . && nh os switch";
          update = "nix flake update --flake \"$NH_FLAKE\" && nos";
        };

        interactiveShellInit = ''
          run() { NIXPKGS_ALLOW_UNFREE=1 nix run --impure "nixpkgs#$1" -- "''${@:2}"; }
          run-pr() { NIXPKGS_ALLOW_UNFREE=1 nix run --impure "github:NixOS/nixpkgs/pull/$1/head#$2" -- "''${@:3}"; }
          shell() { NIXPKGS_ALLOW_UNFREE=1 nix shell --impure "nixpkgs#"''${^@}; }
          shell-pr() {
            local pr=$1; shift
            NIXPKGS_ALLOW_UNFREE=1 nix shell --impure "github:NixOS/nixpkgs/pull/$pr/head#"''${^@}
          }
        '';
      };
    };
  };
}
