{ ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
      btw = "echo I use nixos, btw";
      ls = "eza --icons";
      ll = "eza -lah --icons";
      la = "eza -a --icons";
      tree = "eza --tree --icons";
    };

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
      set -g fish_greeting ""
      fastfetch

      complete -c cc -f -a "(__fish_complete_directories ~/.config/)"
      complete -c cl -f -a "(__fish_complete_directories ~/.local/)"
    '';
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };
}
