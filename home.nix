{config, pkgs,inputs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  home.stateVersion = "26.11";

  imports = [
      inputs.zen-browser.homeModules.beta
      # or inputs.zen-browser.homeModules.twilight
      # or inputs.zen-browser.homeModules.twilight-official
    ];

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

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fastfetch
      set fish_greeting ""
    '';
  };

  programs.fastfetch = {
    enable = true;
  };

  programs.kitty = {
    enable = true;
    settings = {
      shell = "fish";
    };
  };

  programs.discord = {
    enable = true;
  };

  programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
    };
}
