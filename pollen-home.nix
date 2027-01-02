{ ... }:
{
  programs.pollen = {
    enable = true;
    package = null; # NixOS already installs packages.pollen-desktop
    # settings.audio.enable_sounds = false;
  };
}
