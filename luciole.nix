{ ... }:
{

  xdg.configFile."gtk-3.0/bookmarks".text = ''
    file:///home/pirate/.config .config
    file:///home/pirate/.local .local
    file:///etc/nixos nixos
  '';

  programs.luciole = {
    enable = true;
    package = null; # NixOS already installs packages.luciole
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
