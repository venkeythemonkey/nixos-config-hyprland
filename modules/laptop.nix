{
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
    HandlePowerKey = "ignore";
    HandlePowerKeyLongPress = "poweroff";
  };

  services.fprintd.enable = true;
  services.power-profiles-daemon.enable = true;

  security.pam.services.sudo.fprintAuth = true;
}
