_: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      la = "ls -la --color=auto";
      ls = "ls --color=auto";
      ".." = "cd ..";
      "nix-switch" = "sudo darwin-rebuild switch --flake ~/nix/config";
    };
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$directory $status$character";
      character = {
        success_symbol = "[λ](bold bright-green)";
        error_symbol = "[λ](bold bright-red)";
      };
      directory = {
        truncation_length = 0;
        truncate_to_repo = false;
        home_symbol = "~";
        style = "italic purple";
        format = "\\[[$path]($style)\\]";
      };
      status = {
        disabled = false; # It's disabled by default
        format = "[\\[$status\\]]($style) ";
        style = "bold red";
      };
    };
  };
}
