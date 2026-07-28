{
  networking = {
    hostName = "expertbook-p1";
    networkmanager.enable = true;
    firewall.allowedTCPPorts = [ 22 ];
  };

  services.openssh.enable = true;
}
