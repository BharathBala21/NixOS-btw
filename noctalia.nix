{ ... }:

{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      bar = {
        default = {
          position = "bottom";
        };
      };

      shell = {
        screen_time_enabled = true;
        corner_radius_scale = 0;
        button_borders      = false;
        input_borders = false;
        card_borders = false;
      };
      theme = {
        source = "wallpaper";
        wallpaper_scheme = "m3-content";
        templates = {
          enable_builtin_templates = true;
          builtin_ids              = [
                 "hyprland"
                 "cava"
                 "kitty"
                 "gtk3"
                 "gtk4"
                 "qt"
          ];
        };
      };
      wallpaper = {
        directory = "/home/pirate/Pictures/Wallpapers";
      };
    };
  };
}
