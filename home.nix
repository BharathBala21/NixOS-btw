{config, pkgs,inputs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  home.stateVersion = "26.11";

  imports = [
      inputs.zen-browser.homeModules.beta
      # or inputs.zen-browser.homeModules.twilight
      # or inputs.zen-browser.homeModules.twilight-official

      inputs.sonora.homeModules.default
      inputs.nixcord.homeModules.nixcord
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
    enable = false;
  };

  programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
    };


    programs.sonora = {
      enable = true;
    };


    programs.nixcord = {
        enable = true;
        discord.phoenix = {
          enable = true;
          clientMod = "sunbird";
        };

        # Optional: add Sunbird and its plugins
        # discord.phoenix.clientMod = "sunbird";
        config.plugins.sunbird = {
          platform-indicators.enable = true;
          preview-message.enable = true;
          read-all.enable = true;
          silent-typing.enable = true;
          anonymise-file-names.enable = true;
          call-timer.enable = true;
          game-activity-toggle.enable = true;
          member-count.enable = true;
          message-logger = {
            enable = true;
            keepAcrossRestarts = true;
          };
          no-ads.enable = true;
          no-pending-count.enable = true;
          valid-user.enable = true;
        };
      };

}
