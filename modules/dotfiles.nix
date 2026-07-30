{ config, pkgs, ... }:

let
  dotfilesDirectory =
    "${config.users.users.venkatesh.home}/nixos-config-hyprland/dotfiles";
  dotfilesTarget = config.users.users.venkatesh.home;
  stowPackages = [
    "fish"
    "flameshot"
    "hypr"
    "kitty"
    "noctalia"
  ];
in
{
  # Validate and restow managed dotfiles during user activation.
  system.userActivationScripts.stowDotfiles.text = ''
    if [ "''${USER:-}" = "venkatesh" ]; then
      ${pkgs.coreutils}/bin/mkdir -p \
        "${dotfilesTarget}/Pictures/Screenshots"

      legacyWaybarConfig="${dotfilesTarget}/.config/waybar"
      if [ -L "$legacyWaybarConfig" ] && \
        [ "$(${pkgs.coreutils}/bin/realpath --canonicalize-missing "$legacyWaybarConfig")" = \
          "${dotfilesDirectory}/waybar/.config/waybar" ]
      then
        ${pkgs.coreutils}/bin/rm -- "$legacyWaybarConfig"
      fi

      legacyRofiConfig="${dotfilesTarget}/.config/rofi"
      if [ -L "$legacyRofiConfig" ] && \
        [ "$(${pkgs.coreutils}/bin/realpath --canonicalize-missing "$legacyRofiConfig")" = \
          "${dotfilesDirectory}/rofi/.config/rofi" ]
      then
        ${pkgs.coreutils}/bin/rm -- "$legacyRofiConfig"
      fi

      if ${pkgs.stow}/bin/stow \
        --simulate \
        --stow \
        --dir="${dotfilesDirectory}" \
        --target="${dotfilesTarget}" \
        ${toString stowPackages}
      then
        if ! ${pkgs.stow}/bin/stow \
          --stow \
          --dir="${dotfilesDirectory}" \
          --target="${dotfilesTarget}" \
          ${toString stowPackages}
        then
          echo "warning: Stow failed; existing links were left in place where possible" >&2
        fi
      else
        echo "warning: Stow preflight found a conflict; no dotfile links were changed" >&2
      fi
    fi
  '';
}
