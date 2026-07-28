{
  networking = {
    hostName = "expertbook-p1";
    networkmanager.enable = true;
    firewall.allowedTCPPorts = [ 22 ];
  };

  programs.nm-applet.enable = true;

  services.openssh.enable = true;
}
