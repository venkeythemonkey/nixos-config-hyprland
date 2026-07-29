{ pkgs, ... }:

let
  baseTheme = pkgs.catppuccin-sddm.override {
    flavor = "mocha";
    accent = "mauve";
    font = "JetBrainsMono Nerd Font";
    fontSize = "12";
  };

  theme = baseTheme.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or [ ]) ++ [ ./sddm-clock-12h.patch ];
  });
in
{
  services.xserver = {
    enable = true;
    excludePackages = [ pkgs.xterm ];
  };

  services.displayManager = {
    defaultSession = "hyprland-uwsm";
    sddm = {
      enable = true;
      extraPackages = [ theme ];
      theme = "${theme}/share/sddm/themes/catppuccin-mocha-mauve";
    };
  };

  environment.systemPackages = [ theme ];
}
