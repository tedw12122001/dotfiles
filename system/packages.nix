{ pkgs, ... }:

{
    imports = [
	../modules/nixvim/nixvim.nix
	../modules/nixvim/keymaps.nix
    ];

    environment.systemPackages = with pkgs; [
	audacious   # MP3 Player
	bibata-cursors
	bitwarden-desktop
	brave-origin
	cosmic-ext-calculator
	flavours
	fzf
	git
	github-cli
	goofcord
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
	tmux
	translate-shell   # cli translation
	vlc
	wget
	whitenoise
	yt-dlp
	zathura   # pdf viewer 
	zotero
	zsh-autosuggestions
    ];

    programs.hyprland = {
	enable          = true;
	xwayland.enable = true;
    };

    programs.zsh.enable = true;
    users.defaultUserShell = pkgs.zsh;

    nixpkgs.config.allowUnfree = true;

    services.flatpak.enable = true;
    # The following is then required: "flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo && flatpak update"

}
