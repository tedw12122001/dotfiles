{ pkgs, ... }:

{

    environment.systemPackages = with pkgs; [
	devenv
	gparted
	guitarix
	mpd   # Music daemon for rmpc.
	mpv
	neural-amp-modeler-lv2
	qbittorrent
	reaper
	rmpc
	vesktop
    ];

}
