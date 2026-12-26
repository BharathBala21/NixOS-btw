{config, pkgs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  programs.git.enable = true;
  home.stateVersion = "26.11";
  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use nixos, btw";
    };
  };
}
