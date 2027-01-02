{ ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fastfetch
      set fish_greeting ""
      starship init fish | source
    '';
  };
}
