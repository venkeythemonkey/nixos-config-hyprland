{ config, pkgs, ... }:

let
  dotfilesDirectory =
    "${config.users.users.venkatesh.home}/nixos-config-hyprland/dotfiles";
  dotfilesTarget = config.users.users.venkatesh.home;
in
{
  # Validate and restow the Fish dotfiles during user activation.
  system.userActivationScripts.stowFishDotfiles.text = ''
    if [ "''${USER:-}" = "venkatesh" ]; then
      if [ ! -d "${dotfilesDirectory}/fish" ]; then
        echo "warning: skipping Stow; Fish dotfiles are missing" >&2
      elif ${pkgs.stow}/bin/stow \
        --simulate \
        --restow \
        --dir="${dotfilesDirectory}" \
        --target="${dotfilesTarget}" \
        fish
      then
        if ! ${pkgs.stow}/bin/stow \
          --restow \
          --dir="${dotfilesDirectory}" \
          --target="${dotfilesTarget}" \
          fish
        then
          echo "warning: Stow failed; existing links were left in place where possible" >&2
        fi
      else
        echo "warning: Stow preflight found a conflict; no Fish links were changed" >&2
      fi
    fi
  '';
}
