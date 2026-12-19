{ ... }:

{
    services.devmon.enable = true;
    services.gvfs.enable = true;     
    services.udisks2.enable = true;   # Allow usb stick

    services.xserver.xkb = {
	layout  = "us";
	variant = "intl";
    };
    console.keyMap = "uk";
    
    environment.variables = {
	XCURSOR_THEME = "Bibata-Modern-ICE";
	XCURSOR_SIZE = "24";
    };

    hardware.bluetooth = {
	enable      = true;
	powerOnBoot = true;
    };

    services.printing.enable = true;
}

