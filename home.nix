{config, pkgs,inputs, ...}:

{
  home.username = "pirate";
  home.homeDirectory = "/home/pirate";
  home.stateVersion = "26.11";

  xdg.configFile."hypr".source =
    config.lib.file.mkOutOfStoreSymlink
      "/etc/nixos/modules/hyprland";

  xdg.configFile."zen/default/chrome/noctalia-userChrome.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/pirate/.cache/noctalia/zen-browser/zen-userChrome.css";

  xdg.configFile."zen/default/chrome/noctalia-userContent.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/pirate/.cache/noctalia/zen-browser/zen-userContent.css";

  imports = [
      ./noctalia.nix
      inputs.zen-browser.homeModules.beta
      # or inputs.zen-browser.homeModules.twilight
      # or inputs.zen-browser.homeModules.twilight-official

      inputs.sonora.homeModules.default
      inputs.nixcord.homeModules.nixcord
      inputs.noctalia.homeModules.default
      inputs.luciole.homeModules.default
      ./fastfetch.nix
      ./mpv.nix
      ./nixcord.nix
      ./luciole.nix
      ./yazi.nix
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
      starship init fish | source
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
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        };

        userChrome = ''
          @import "noctalia-userChrome.css";

          * {
            border-radius: 0px !important;
          }
        '';

        userContent = ''
          @import "noctalia-userContent.css";

          * {
            border-radius: 0px !important;
          }
        '';

      };

    };


    programs.sonora = {
      enable = true;
      settings = {
        appearance.theme = "noctalia";
        appearance.rounding = "square";
        player_bar.layout = "compact";
        discord = {
          presence = true;
          sonora_button = false;
          name = "title";
        };
        library = {
          folders = ["/home/pirate/Music"];
        };
      };
    };





}
