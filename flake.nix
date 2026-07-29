{
  description = "Venkatesh's NixOS Hyprland configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    noctalia.url = "github:noctalia-dev/noctalia/e251ca0b34e2ecc12a61fb19d60fa2958598dc55";
  };

  outputs = { self, nixpkgs, noctalia, ... }: {
    nixosConfigurations.expertbook-p1 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit self; };
      modules = [
        ./hosts/expertbook-p1
        noctalia.nixosModules.default
        { system.configurationRevision = self.rev or self.dirtyRev or null; }
      ];
    };
  };
}
