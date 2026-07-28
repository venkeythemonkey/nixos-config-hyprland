{ pkgs, ... }:

{
  # Avoid the large speech synthesis closure unless accessibility requires it.
  services.speechd.enable = false;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
    kitty
    rofi
    waybar
  ];
}
