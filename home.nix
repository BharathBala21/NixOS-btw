{config, pkgs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  home.stateVersion = "26.11";
  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use nixos, btw";
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "BharathBala21";
        email = "bharathchandra92251@gmail.com";
      };
    };
  };
}
