{ config, inputs, ... }:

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
    inputs.pollen.homeModules.default

    ./noctalia.nix
    ./luciole.nix
    ./nixcord.nix
    ./zen.nix
    ./sonora.nix
    ./kitty.nix
    ./fish.nix
    ./git.nix
    ./fastfetch.nix
    ./mpv.nix
    ./yazi.nix
    ./zeditor.nix
    ./pollen-home.nix
  ];

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use nixos, btw";
    };
  };
}
