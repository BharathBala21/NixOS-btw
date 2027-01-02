

{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];


  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;


  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos-btw";

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";

  boot.loader.systemd-boot.configurationLimit = 5;
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  services.gvfs.enable = true; #for luciole
  services.xserver.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  services = {
    desktopManager.plasma6.enable = true;
    displayManager = {
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };
  };
programs.hyprland.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = false;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };


  users.users."pirate" = {
    isNormalUser = true;
    description = "pirate";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  programs.gpu-screen-recorder.enable = true;

  programs.steam = {
    enable = true;
  };

  xdg.portal = {
    enable = true;
    # Add extraPortals if you want a fallback backend, e.g. pkgs.xdg-desktop-portal-gtk
    config = {
      hyprland = {
        default = [ "hyprland" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = "luciole;gtk";
      };
    };
  };



   environment.variables.EDITOR = "vim";

   environment.systemPackages = with pkgs; [
     vim
     hyprland
     hyprpicker
     brightnessctl
     aria2
     jq
     eza
   ];

   fonts.packages = with pkgs; [
     noto-fonts
     noto-fonts-cjk-sans
     noto-fonts-color-emoji
     liberation_ttf
     fira-code
     fira-code-symbols
     mplus-outline-fonts.githubRelease
     dina-font
     proggyfonts
     nerd-fonts.iosevka
   ];
   nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11";
  hardware.bluetooth = {
  enable = true;
  powerOnBoot = true;
};

nix.settings = {
  extra-substituters = [
    "https://sonora.cachix.org"
    "https://noctalia.cachix.org"
  ];

  extra-trusted-public-keys = [
    "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
    "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
  ];
};
}
