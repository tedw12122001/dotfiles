{ config,  ... }:

let
  c = config.lib.stylix.colors;
in{
    xdg.configFile."kitty/colours.conf".text = ''
	foreground            #${c.base05}
	background            #${c.base00}
	selection_foreground  #${c.base00}
	selection_background  #${c.base05}
	cursor                #${c.base05}
	cursor_text_color     #${c.base00}
	url_color             #${c.base0D}

	active_border_color   #${c.base0D}
	inactive_border_color #${c.base03}

	active_tab_foreground   #${c.base00}
	active_tab_background   #${c.base0D}
	inactive_tab_foreground #${c.base05}
	inactive_tab_background #${c.base01}
	tab_bar_background      #${c.base00}

	color0  #${c.base00}
	color1  #${c.base08}
	color2  #${c.base0B}
	color3  #${c.base0A}
	color4  #${c.base0D}
	color5  #${c.base0E}
	color6  #${c.base0C}
	color7  #${c.base05}
	color8  #${c.base03}
	color9  #${c.base08}
	color10 #${c.base0B}
	color11 #${c.base0A}
	color12 #${c.base0D}
	color13 #${c.base0E}
	color14 #${c.base0C}
	color15 #${c.base07}
      '';
}
