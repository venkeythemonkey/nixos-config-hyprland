# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "expertbook-p1"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."venkatesh" = {
    isNormalUser = true;
    description = "Venkatesh S";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable the modern Nix command and flakes.
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Install the nh command-line helper for NixOS.
  programs.nh.enable = true;
  programs.nh.flake =
    "${config.users.users.venkatesh.home}/nixos-config-hyprland";
  programs.nh.clean = {
    enable = true;
    dates = "weekly";
    extraArgs = "--keep 3 --keep-since 7d";
  };

  # Enable Fish as the login shell for the user.
  programs.fish.enable = true;

  # Support trusted third-party Linux binaries not packaged for NixOS.
  programs.nix-ld.enable = true;

  # Validate and restow the Fish dotfiles during user activation.
  system.userActivationScripts.stowFishDotfiles.text =
    let
      dotfilesDirectory =
        "${config.users.users.venkatesh.home}/nixos-config-hyprland/dotfiles";
      dotfilesTarget = config.users.users.venkatesh.home;
    in
    ''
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

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
     vim
     git
     fastfetch
     bubblewrap
     stow
     jq
     btop
     fzf
     ripgrep
     tree
     which
     file
     curl
     wget
     unzip
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Check the Btrfs filesystem for checksum errors each month.
  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly";
    fileSystems = [ "/" ];
  };

  # Provide a small compressed swap device in RAM.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 25;
    memoryMax = 4 * 1024 * 1024 * 1024;
    priority = 100;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
