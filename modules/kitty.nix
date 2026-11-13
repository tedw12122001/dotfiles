{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    extraConfig = ''
      cursor_trail 10
      map ctrl+backspace send_text all \x17
      modify_font cell_height 140%
      background_opacity 0.9
      background_blur 20
    '';
    keybindings = {
      "ctrl+shift+left"  = "no_op";
      "ctrl+shift+right" = "no_op";
    };
  };
}
