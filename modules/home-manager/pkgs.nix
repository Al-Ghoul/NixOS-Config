{pkgs, ...}: {
  home.packages = with pkgs; [
    # Browsers
    brave
    firefox-devedition

    grc

    mpvpaper

    # Dev related
    tmux-sessionizer
    tree
    lazydocker
    gh # GitHub CLI

    # Misc
    pomodoro-gtk
    obsidian

    # Social
    vesktop
    discord

    # sends desktop notifications to a notification daemon
    libnotify

    # Pulseaudio command line mixer
    pamixer
    pavucontrol

    # Screenshotting
    grim
    slurp # Area selection
    swappy # Annotations

    wl-clipboard # required by cliphist's service

    hyprpicker

    telegram-desktop

    gromit-mpx

    # davinci-resolve-studio

    gitflow

    inkscape # SVG editor

    scrcpy # Android screen mirroring

    (pkgs.callPackage ../nix-os/blender-bin.nix {})

    nur.spotify-adblock
  ];
}
