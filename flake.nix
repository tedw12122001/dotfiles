{
    description = "A flake";

    inputs = {
	nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

	whitenoise = {
	    url = "github:clearcmos/whitenoise-cli";
	    inputs.nixpkgs.follows = "nixpkgs";
	};

	nixvim.url = "github:nix-community/nixvim";
    };

    outputs = {
	self,
	nixpkgs,
	whitenoise,
	nixvim,
	glide,
	...
    } @ inputs:

    let
	system = "x86_64-linux";
        lib = nixpkgs.lib;
    in {
	nixosConfigurations.nixos = lib.nixosSystem {
	    inherit system;
	    specialArgs = { inherit inputs; }; 
	    modules = [
		./configuration.nix
	        nixvim.nixosModules.nixvim            
		{
		    nixpkgs.overlays = [
			whitenoise.overlays.default
		    ];
		}
	    ];
	};
    };
}
