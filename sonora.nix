{ ... }:

{
  programs.sonora = {
    enable = true;
    settings = {
      appearance.theme = "pollen-theme";
      appearance.rounding = "square";
      player_bar.layout = "compact";
      discord = {
        presence = true;
        sonora_button = false;
        name = "title";
      };
      library = {
        folders = [ "/home/pirate/Music" ];
      };
    };
  };
}
