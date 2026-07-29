{
  services.xserver.enable = true;

  services.displayManager = {
    defaultSession = "hyprland-uwsm";
    sddm.enable = true;
  };
}
