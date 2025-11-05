{ primaryUser, ... }:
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
    };
  };
}
