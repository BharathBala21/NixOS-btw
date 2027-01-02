{ ... }:
{
  programs.pollen = {
    enable = true;
    package = null; # NixOS already installs packages.pollen-desktop
    # settings.audio.enable_sounds = false;
    settings = {
      wallpaper = {
        directory = "/home/pirate/Pictures/Wallpapers";
      };

      bar = {
        order = [
          "default"
          "bottom"
        ];

        bottom = {
          auto_hide = "smart";
          auto_hide_delay_ms = 0;
          auto_hide_reserve_space = false;
          center = [
            "dock"
            "launcher"
          ];
          concave_edge_corners = true;
          enabled = true;
          end = [ ];
          fit_content = true;
          group = [ ];
          hover_highlight = true;
          layer = "top";
          margin_edge = 0;
          margin_ends = 12;
          margin_opposite_edge = 0;
          padding = 14;
          position = "right";
          reserve_space = false;
          scale = 1.75;
          show_on_workspace_switch = true;
          show_tooltip = true;
          start = [ ];
          thickness = 56;
          widget_spacing = 6;

          empty_space = {
            click_through = false;
          };

          font = {
            italic = false;
            scale = 1.0;
            weight = 500;
          };

          widget_background = {
            border_width = 1.0;
            color = "surface_container";
            enabled = false;
            opacity = 1.0;
            padding = 6.0;
            thickness = 0.7599999904632568;
          };
        };

        default = {
          auto_hide = "off";
          auto_hide_delay_ms = 0;
          auto_hide_reserve_space = false;
          center = [
            "clock"
          ];
          concave_edge_corners = true;
          enabled = true;
          end = [
            "tray"
            "privacy"
            "notifications"
            "network"
            "volume"
            "battery"
            "control-center"
          ];
          fit_content = false;
          group = [ ];
          hover_highlight = true;
          layer = "top";
          margin_edge = 0;
          margin_ends = "5%";
          margin_opposite_edge = 0;
          padding = 14;
          position = "top";
          reserve_space = true;
          scale = 1.0;
          show_on_workspace_switch = true;
          show_tooltip = true;
          start = [
            "workspaces"
            "active_window"
          ];
          thickness = 34;
          widget_spacing = 10;

          empty_space = {
            click_through = false;
          };

          font = {
            italic = false;
            scale = 1.0;
            weight = 500;
          };

          widget_background = {
            border_width = 1.0;
            color = "surface_container";
            enabled = false;
            opacity = 1.0;
            padding = 6.0;
            thickness = 0.7599999904632568;
          };
        };
      };
    };
  };
}
