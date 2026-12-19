{ pkgs, ... }:

{
  languages.python = {
    enable = true;
    package = pkgs.python3.withPackages (ps: [ ps.pytest ]);
  };

  git-hooks.hooks.ruff-format.enable = true;
}
