{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      # dev tools
      curl
      wget
      vim
      tmux
      bottom
      tree
      ripgrep
      gh

      # programming languages
      bun
      python
      nodejs
      corepack

      # misc
      nixd
      nixfmt-rfc-style
      yt-dlp
      ffmpeg

      # fonts
      nerd-fonts.caskaydia-cove
    ];
  };
}
