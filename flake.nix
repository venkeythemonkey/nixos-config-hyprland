{
  description = "Venkatesh's NixOS Hyprland configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    waybar.url = "github:Alexays/Waybar";
  };

  outputs = { self, nixpkgs, waybar, ... }: {
    nixosConfigurations.expertbook-p1 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit self; };
      modules = [
        ./hosts/expertbook-p1
        { nixpkgs.overlays = [ waybar.overlays.default ]; }
        { system.configurationRevision = self.rev or self.dirtyRev or null; }
      ];
    };
  };
}
