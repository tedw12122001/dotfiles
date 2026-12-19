{ pkgs, inputs, ... }:

{
    environment.systemPackages = with pkgs; [
	audacious   # MP3 Player
	bat
	bibata-cursors
	bitwarden-desktop
	brave-origin
	cosmic-ext-calculator
	devenv
	fzf
	git
	github-cli
	gotop
	gparted
	guitarix
	hyprpolkitagent
	inkscape
	kdePackages.gwenview   # Image viewer
	kitty
	libreoffice
	localsend
	mpd   # Music daemon for rmpc.
	mpv
	nautilus
	neural-amp-modeler-lv2
	nixd   # Nix LSP
	noctalia
	pavucontrol   # Audio device control
	qbittorrent
	ranger
	reaper
	rmpc
	spotify
	stremio-linux-shell
	texliveFull
	tinymist   # Typst LSP
	tmux
	translate-shell   # cli translation
	typst
	vesktop
	vlc
	wget
	whitenoise
	zapfast
	zathura   # pdf viewer
	zotero
	
	# From flake
        (inputs.vieb-nix.packagesFunc pkgs).vieb
    ];

  programs.nix-ld.enable = true;

    programs.hyprland = {
	enable          = true;
	xwayland.enable = true;
    };

    users.defaultUserShell = pkgs.zsh;
    programs.zsh = {
	enable = true;
	ohMyZsh = {
	    enable = true;
	    plugins = [
		"zsh-autosuggestions"
		"zsh-syntax-highlighting"
	    ];
	};
    };

    nixpkgs.config.allowUnfree = true;

    services.flatpak.enable = true;
    services.flatpak.packages = [
    ];

}
