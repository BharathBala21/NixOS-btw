{ ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      shell = "fish";
      include = "themes/pollen-theme.conf";
      font_family = "Iosevka Nerd Font Mono";
      # bold_font = "Iosevka Nerd Font Mono Bold";
      font_size = "12";
      remember_window_size = "no";
    };
  };
}
