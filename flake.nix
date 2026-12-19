{

    description = "A flake";

    inputs = {
	nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

	nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

	home-manager = {
	    url = "github:nix-community/home-manager";
	    inputs.nixpkgs.follows = "nixpkgs";
	};

	stylix = {
	    url = "github:nix-community/stylix";
	    inputs.nixpkgs.follows = "nixpkgs";
	};

	whitenoise = {
	    url = "github:clearcmos/whitenoise-cli";
	    inputs.nixpkgs.follows = "nixpkgs";
	};

	nixvim.url = "github:nix-community/nixvim";
    };

    outputs = {
	nixpkgs,
	nix-flatpak,
	home-manager,
	stylix,
	whitenoise,
	nixvim,
	...
	} @ inputs:

	let
	    system = "x86_64-linux";
	    lib = nixpkgs.lib;

	in {
	    nixosConfigurations = {
		nixos = lib.nixosSystem {
		    inherit system;
		    specialArgs = { inherit inputs; }; 
		    modules = [
			./configuration.nix
			nix-flatpak.nixosModules.nix-flatpak
			home-manager.nixosModules.home-manager
			{
			    home-manager = {
				useGlobalPkgs = true;
				useUserPackages = true;
				users.ted = {
				    imports = [
					./home.nix
					nixvim.homeModules.nixvim
					stylix.homeModules.stylix
				    ];
				};
			    };
			    nixpkgs.overlays = [
				whitenoise.overlays.default
			    ];
			}
		    ];
		};

		laptop1 = lib.nixosSystem {
		    inherit system;
		    specialArgs = { inherit inputs; }; 
		    modules = [
			./hosts/laptop1/configuration.nix
			nix-flatpak.nixosModules.nix-flatpak
			home-manager.nixosModules.home-manager
			{
			    home-manager = {
				useGlobalPkgs = true;
				useUserPackages = true;
				users.ted = {
				    imports = [
					./home.nix
					nixvim.homeModules.nixvim
					stylix.homeModules.stylix
				    ];
				};
			    };
			    nixpkgs.overlays = [
				whitenoise.overlays.default
			    ];
			}
		    ];
		};
	    };
	};
}
