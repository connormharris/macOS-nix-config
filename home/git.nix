{ primaryUser, ... }:
{
  programs.git = {
    enable = true;
    userName = "connormharris";
    userEmail = "connor@synapdeck.com";

    lfs.enable = true;

    ignores = [ "**/.DS_STORE" ];

    extraConfig = {
      github = {
        user = primaryUser;
      };
      init = {
        defaultBranch = "main";
      };
    };
  };
}
