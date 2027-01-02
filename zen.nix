{ config, ... }:

{
  xdg.configFile."zen/default/chrome/noctalia-userChrome.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/pirate/.cache/noctalia/zen-browser/zen-userChrome.css";

  xdg.configFile."zen/default/chrome/noctalia-userContent.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/pirate/.cache/noctalia/zen-browser/zen-userContent.css";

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
}
