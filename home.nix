{ pkgs, config,  ... }:

let
  modules = "/home/ted/dotfiles/modules";
  link = config.lib.file.mkOutOfStoreSymlink;
in

{
    home = {
	username      = "ted";
	homeDirectory = "/home/ted";
	stateVersion  = "26.05";
	pointerCursor = {
	    enable     = true;
	    gtk.enable = true;
	    package    = pkgs.bibata-cursors;
	    name       = "Bibata-Modern-ICE";
	    size       = 16;
	};
    };

    imports = [
      ./modules
      ./modules/kitty/kitty.stylix.nix
    ];

    programs.home-manager.enable = true;

    home.file = {
	".zshrc".source = link "${modules}/.zshrc";
    };

    xdg.configFile = {
	"kitty/kitty.conf".source = link "${modules}/kitty/kitty.conf";
	"noctalia" = {
	    source = link "${modules}/noctalia";
	    recursive = true;
	};
	"hypr/hyprland.lua" = {
	    source = link "${modules}/hypr/hyprland.lua";
	    recursive = true;
	};
	"ranger/rifle.conf".source = link "${modules}/rifle.conf";
    };
}
