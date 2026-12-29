{config, pkgs,inputs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  home.stateVersion = "26.11";

  xdg.configFile."hypr".source =
    config.lib.file.mkOutOfStoreSymlink
      "/etc/nixos/modules/hyprland";

  imports = [
      inputs.zen-browser.homeModules.beta
      # or inputs.zen-browser.homeModules.twilight
      # or inputs.zen-browser.homeModules.twilight-official

      inputs.sonora.homeModules.default
      inputs.nixcord.homeModules.nixcord
      inputs.noctalia.homeModules.default
      ./noctalia.nix
      ./fastfetch.nix
      ./mpv.nix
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



  programs.kitty = {
    enable = true;
    settings = {
      shell = "fish";
      include = "themes/noctalia.conf";
      font_family = "Iosevka Nerd Font Mono";
      # bold_font = "Iosevka Nerd Font Mono Bold";
      font_size = "12";
      remember_window_size = "no";
    };
  };

  programs.discord = {
    enable = false;
  };

  programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;

      policies = {
         DontCheckDefaultBrowser = true;
         DisableTelemetry = true;
      };

      profiles.default = {
        mods = [
          "a6335949-4465-4b71-926c-4a52d34bc9c0" #better find
          "f7c71d9a-bce2-420f-ae44-a64bd92975ab" #better unloaded
        ];
        sine.enable = false;
        settings = {
          "zen.welcome-screen.seen" = true;

        };

      };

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
