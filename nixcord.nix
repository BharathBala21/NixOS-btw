{...}: {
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
