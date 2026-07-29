{ pkgs, ... }:

{
  # Avoid the large speech synthesis closure unless accessibility requires it.
  services.speechd.enable = false;

  programs.hyprland = {
    enable = true;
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
    pavucontrol
    rofi
    waybar
  ];
}
