{
  programs.git = {
    enable = true;
    lfs.enable = true;
    ignores = [ "**/.DS_STORE" ];

    settings = {
      user = {
        name = "connormharris";
        email = "connor@synapdeck.com";
      };
      init = {
        defaultBranch = "master";
      };

      # Useful aliases
      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        unstage = "reset HEAD --";
        last = "log -1 HEAD";
        visual = "log --graph --oneline --all";
      };

      # Helpful settings
      pull.rebase = false; # or true if you prefer rebasing
      push.autoSetupRemote = true; # Auto-push to origin
      core.editor = "vim"; # or your preferred editor

      # Better diffs
      diff.algorithm = "histogram";

      # Credentials
      credential.helper = "osxkeychain"; # Store credentials in macOS keychain
    };
  };

  # Enhanced diff with delta (you already have delta available via home-manager)
  programs.delta.enable = true;

  programs.ssh = {
    enable = true;

    matchBlocks = {
      "github.com" = {
        identityFile = "~/.ssh/id_ed25519";
        user = "git";
      };
    };

    extraConfig = ''
      Host *
        AddKeysToAgent yes
        UseKeychain yes
        IdentityFile ~/.ssh/id_ed25519
    '';
  };
}
