{ ... }:

{
    stylix = {
	enable = true;
	enableReleaseChecks = false;
	autoEnable = false;	
    ### Christmas Theme ###
	base16Scheme = {
	    scheme = "Christmas";
	    base00 = "2A2C2E"; # charcoal background
	    base01 = "34373A"; # lighter background (status bars, line numbers)
	    base02 = "0B3D2E"; # selection background (deep evergreen)
	    base03 = "7A8087"; # comments, invisibles
	    base04 = "A9AFB5"; # dark foreground (status bar text)
	    base05 = "FAF7F2"; # default text (snow white)
	    base06 = "F5F1EA"; # light foreground
	    base07 = "FFFFFF"; # brightest foreground
	    base08 = "FF5A5F"; # variables (lightened Russian Red)
	    base09 = "FF7A1F"; # constants (lightened Persimmon)
	    base0A = "FFD500"; # classes (Gold)
	    base0B = "17CF1D"; # strings (Bright Permanent Green)
	    base0C = "F05800"; # support, escapes (Persimmon)
	    base0D = "6C77F0"; # functions (lightened Real Blue)
	    base0E = "E03A3E"; # keywords (red)
	    base0F = "3E9B73"; # embedded (light evergreen)
	};
	targets = {
	    nixvim.enable = true;
	    bat.enable = true;
	    fzf.colors.enable = true;
	};
    };
}
