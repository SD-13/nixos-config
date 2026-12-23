{ inputs, ... }:
{
  flake.modules.homeManager.packages =
    {
      lib,
      pkgs,
      ...
    }:
    {
      home.packages =
        with pkgs;
        [
          fd
          jq
          nh
          pipenv
          python3
          ripgrep
          telegram-desktop
          tor-browser
          alarm-clock-applet
          playwright
          kubernetes-helm
          k9s
          devenv
          qbittorrent
          vim
          grim
          slurp
          satty
          traceroute
          net-tools
          bind
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
          gcc
          gnumake
          unzip
          wl-clipboard
          slack
          zoom-us
        ];
    };
}
