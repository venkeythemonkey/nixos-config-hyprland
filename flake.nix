{
  description = "Venkatesh's NixOS Hyprland configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    hyprland.url = "github:hyprwm/Hyprland/5c9377c15f85c50648f35ca5a213754f95b93ca0";
    noctalia.url = "github:noctalia-dev/noctalia/e251ca0b34e2ecc12a61fb19d60fa2958598dc55";
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter/d6275cbcb5b9acae2348bed16e358aa6c2cf8188";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, hyprland, noctalia, noctalia-greeter, ... }: {
    nixosConfigurations.expertbook-p1 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit self hyprland; };
      modules = [
        ./hosts/expertbook-p1
        noctalia.nixosModules.default
        noctalia-greeter.nixosModules.default
        { system.configurationRevision = self.rev or self.dirtyRev or null; }
      ];
    };
  };
}
