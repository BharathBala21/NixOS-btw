{ ... }:

{
  programs.fish = {
    enable = true;

    functions = {
      cc = ''
        if test (count $argv) -eq 0
          cd ~/.config
        else
          cd ~/.config/(string join / $argv)
        end
      '';

      cl = ''
        if test (count $argv) -eq 0
          cd ~/.local
        else
          cd ~/.local/(string join / $argv)
        end
      '';
    };

    interactiveShellInit = ''
      fastfetch
      set fish_greeting ""
      alias btw="echo I use nixos, btw"
      complete -c cc -f -a "(__fish_complete_directories ~/.config/)"
      complete -c cl -f -a "(__fish_complete_directories ~/.local/)"
    '';
  };
  programs.starship = {
      enable = true;
      enableFishIntegration = true;
    };
}
