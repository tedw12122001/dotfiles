{ config,  ... }:

let
  c = config.lib.stylix.colors;
in{
xdg.configFile."hypr/colours.lua".text = ''
    return {
	general = {
	    col = {
		active_border   = "#${c.base0D}",
		inactive_border = "#${c.base03}",
	    },
	},
    }
'';
}
