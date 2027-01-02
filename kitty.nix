{ ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      shell = "fish";
      include = "themes/noctalia.conf";
      font_family = "Iosevka Nerd Font Mono";
      # bold_font = "Iosevka Nerd Font Mono Bold";
      font_size = "12";
      remember_window_size = "no";
    };
  };
}
