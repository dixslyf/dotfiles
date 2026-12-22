{ importModule, ... }:

_: {
  imports = [
    ./aerospace
    ./android
    ./anki
    (importModule ./autorandr { })
    (importModule ./bspwm { })
    ./cambridge
    ./citra
    ./claude-code
    ./codex
    ./default-terminal
    ./dev-man-pages
    ./direnv
    ./discord
    ./distrobox
    ./easyeffects
    ./editorconfig
    ./feh
    ./file-roller
    ./firefox
    ./fish
    ./flameshot
    ./fzf
    ./gh
    ./ghostty
    ./git
    ./gitui
    ./glab
    ./gpg
    ./gpg-agent
    ./gtk
    ./janky-borders
    ./kdenlive
    ./kitty
    ./logseq
    ./lutris
    ./mako
    ./mpv
    ./mullvad-browser
    ./mullvad-vpn
    (importModule ./neovim { })
    ./nexusmods-app
    (importModule ./osu-lazer { })
    ./papis
    ./persistence
    ./picom
    ./pointer-cursor
    ./polkit-agent
    ./polybar
    ./qbittorrent
    ./qmk
    ./qt
    ./qutebrowser
    ./redshift
    (importModule ./rex { })
    ./rofi
    ./sioyek
    ./ssh
    ./syncthing
    ./tealdeer
    ./techmino
    ./tetrio-desktop
    ./thunar
    ./tray-target
    ./udiskie
    ./waybar
    ./wezterm
    (importModule ./wired { })
    ./wlsunset
    ./xdg-terminal-exec
    ./yubikey
    ./yazi
    ./yuzu
    ./zathura
    ./zellij
    ./zotero
    ./zoxide
  ];
}
