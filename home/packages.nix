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
      (python3.withPackages (
        ps: with ps; [
          ipython
          matplotlib
          numpy
          pandas
          polars
          scipy
          seaborn
          sympy
        ]
      ))
      nodejs
      corepack
      ghc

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
