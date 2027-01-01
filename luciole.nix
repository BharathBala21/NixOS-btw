{ ... }:
{

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        show_hidden = true;
        background_opacity = 0.6;
        chooser_show_preview = true;
        corner_radius_scale = 0.0;
        remember_folder_views = true;
      };
    };
  };

}
