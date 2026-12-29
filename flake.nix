{
  description =  "NixOS from Scratch";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
          url =  "github:noctalia-dev/noctalia/cachix";
        };

    zen-browser = {
        url = "github:0xc000022070/zen-browser-flake/beta";
        inputs = {
          # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
          nixpkgs.follows = "nixpkgs";
          home-manager.follows = "home-manager";
        };
      };

    nixcord.url = "github:4evy/nixcord";
    sonora.url = "github:sonorahq/sonora/stable";
    luciole.url = "github:noctalia-dev/luciole";
  };

 outputs = inputs@{self, nixpkgs, home-manager, ...}: {
   nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem{
     system = "x86_64-linux";
     modules = [
       ./configuration.nix
       home-manager.nixosModules.home-manager
       {
         home-manager = {
           useGlobalPkgs = true;
           useUserPackages = true;

           extraSpecialArgs = {
                    inherit inputs;
            };

           users.pirate = import ./home.nix;
           backupFileExtension = "backup";
         };
       }
     ];
   };
 };
}
