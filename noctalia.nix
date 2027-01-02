{ pkgs, ... }:

{
  programs.noctalia = {
    enable = true;
    systemd.enable = false;

    extraPackages = [
          pkgs.gpu-screen-recorder
          pkgs.slurp
        ];

    settings = {



      bar = {
        default = {
          position = "bottom";
                border_width = 0;
                capsule_radius = 0;
                concave_edge_corners = true;
                end = [
                  "group:g1"
                  "bar_2"
                  "tray"
                  "notifications"
                  "volume"
                  "brightness"
                  "battery"
                ];
                hover_highlight = true;
                margin_edge = 0;
                margin_ends = 0;
                radius = 0;
                radius_top_left = 0;
                radius_top_right = 0;
                thickness = 32;
          dead_zone.actions = {
            scroll_down = "exec hyprctl dispatch 'hl.dsp.layout(\"focus r\")'";
                    scroll_up = "exec hyprctl dispatch 'hl.dsp.layout(\"focus l\")'";
          };

        };
      };

      shell = {
        screen_time_enabled = true;
        corner_radius_scale = 0;
        button_borders      = false;
        input_borders = false;
        card_borders = false;

        screenshot = {
          annotate = true;
          directory = "/home/pirate/Pictures/Screenshots/";
        };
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
                 "luciole"
          ];
          community_ids = [
            "zed"
            "sonora"
            "zen-browser"
            "starship"
            "yazi"
            "eza"
          ];
        };
      };
      wallpaper = {
        directory = "/home/pirate/Pictures/Wallpapers";
      };
      plugins = {
        enabled = [
          "noctalia/screen_recorder"
          "fel/quill"
        ];

      };

      plugin_settings."fel/quill" = {
        git_history = true;
      };
    };
  };
}
