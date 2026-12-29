{
  description =  "NixOS from Scratch";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
          url =  "github:noctalia-dev/noctalia/cachix";
        };
        noctalia-plugins = {
          url = "github:noctalia-dev/official-plugins";
          flake = false;
        };
        noctalia-community-plugins = {
              url = "github:noctalia-dev/community-plugins";
              flake = false;
            };

    zen-browser = {
        url = "github:0xc000022070/zen-browser-flake/beta";
        inputs = {
          # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
          nixpkgs.follows = "nixpkgs";
          home-manager.follows = "home-manager";
        };
      };

    nixcord.url = "github:Keyruu/nixcord/sunbird-rebase-external-launcher-patch";
    sonora.url = "github:sonorahq/sonora/stable";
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
