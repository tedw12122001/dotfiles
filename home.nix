{ config, ... }:

let
  modules = "/home/ted/dotfiles/modules";
  link = config.lib.file.mkOutOfStoreSymlink;
in { 

    imports = [
	./modules/nixvim/nixvim.nix
	./modules/stylix
    ];

    home = {
	username      = "ted";
	homeDirectory = "/home/ted";
	stateVersion  = "26.05";
	};

    programs.home-manager.enable = true;

    home.file = {
	".zshrc".source = link "${modules}/zsh/.zshrc";
	".latexmkrc".source = link "${modules}/.latexmkrc";
    };

    xdg.configFile = {
	"kitty/kitty.conf".source = link "${modules}/kitty/kitty.conf";
	"hypr/hyprland.lua".source = link "${modules}/hypr/hyprland.lua";
	"zathura/zathurarc".source = link "${modules}/zathura/zathurarc";
	"noctalia" = {
	    source = link "${modules}/noctalia";
	    recursive = true;
	};
    };
}
