{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "sbradbury";
  home.homeDirectory = "/home/sbradbury";
  home.stateVersion = "25.11";

  programs.bash = {
     enable = true;
     shellAliases = {
      # nrs = "sudo nixos-rebuild switch";
       wtf = "What The Fuck";

     };
     #bashrcExtra = ''
      # if [ -z "$PS1" ]; then exit; fi
       #fastfetch
      #'';

     #initExtra = ''
      # export PS1='\[\e[38;5;34m\]\u\[\e[0m\]@\[\e[38;5;196m\]\h\[\e[0m\]:\[\e[38;5;189m\]\w\[\e[0m\] \[\e[38;5;34m>'
     #'';
};

  home.file."dotfiles/bat/config".text = ''
    --theme="Nord"
    --style="numbers,changes,grid"
    --paging=auto
  '';

}
