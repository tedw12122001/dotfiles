{ pkgs, ... }:

{
    #imports = [
    #    ../modules/nixvim/nixvim.nix
    #];


    environment.systemPackages = with pkgs; [
	aerion
	audacious   # MP3 Player
	bibata-cursors
	bitwarden-desktop
	cosmic-ext-calculator
	firefox
	flavours
	fzf
	git
	github-cli
	gotop
	gparted
	guitarix
	hyprpolkitagent
	kdePackages.gwenview   # Image viewer
	kitty
	libreoffice
	localsend
	mpd   # Music daemon for rmpc.
	mpv
	nautilus
	neural-amp-modeler-lv2
	nixd
	noctalia
	pavucontrol   # Audio device control
	qbittorrent
	ranger
	reaper
	rmpc
	spotify
	stow
	stremio-linux-shell
	surf
	texliveFull
  tinymist   # Typst LSP
	tmux
	translate-shell   # cli translation
	typst
	vesktop
	vlc
	wget
	whitenoise
	yt-dlp
	zathura   # pdf viewer
	zed-editor
	zotero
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
    # The following is then required: "flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo && flatpak update"

}
