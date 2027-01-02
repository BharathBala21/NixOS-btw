{ ... }: {
  programs.zed-editor = {
    enable = true;
    userSettings = {
      terminal = {
        shell.program = "fish";
      };
      theme = "Pollen Dark Transparent";
      buffer_font_family = "Iosevka Nerd Font Mono";
    };
  };
}
