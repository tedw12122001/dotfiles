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

    hardware.bluetooth = {
	enable      = true;
	powerOnBoot = true;
    };

    services.printing.enable = true;
}

