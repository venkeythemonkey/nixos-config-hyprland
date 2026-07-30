{ hyprland, pkgs, ... }:

{
  # Avoid the large speech synthesis closure unless accessibility requires it.
  services.speechd.enable = false;

  programs.hyprland = {
    enable = true;
    package = hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    withUWSM = true;
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
    systemd.enable = true;
  };

  programs.hyprlock.enable = true;
  services.hypridle.enable = true;

  systemd.packages = [ pkgs.hyprpolkitagent ];
  systemd.user.services.hyprpolkitagent.wantedBy = [
    "graphical-session.target"
  ];

  environment.systemPackages = with pkgs; [
    brightnessctl
    flameshot
    grim
    hyprpolkitagent
    hyprshutdown
    kitty
    rofi
  ];
}
