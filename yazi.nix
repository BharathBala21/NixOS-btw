{ ... }:

{
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
    shellWrapperName = "y";

    settings = {
      mgr = {
        show_hidden = true;
        sort_by = "natural";
      };
    };

    theme = {
      flavor = {
        dark = "pollen-theme";
        light = "pollen-theme";
      };
    };
  };
}
