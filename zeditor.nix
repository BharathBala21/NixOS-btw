{ ... }: {
  programs.zed-editor = {
    enable = true;
    userSettings = {
      terminal = {
        shell.program = "fish";
      };
      theme = "Noctalia Dark Transparent";
      buffer_font_family = "Iosevka Nerd Font Mono";
    };
  };
}
