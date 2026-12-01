{ ... }:

{ 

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

}
