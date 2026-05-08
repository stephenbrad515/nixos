{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "sbradbury";
  home.homeDirectory = "/home/sbradbury";
  home.stateVersion = "25.11";


  programs.bash = {
    enable = true;
    
    # Define your aliases here specifically for Bash
    shellAliases = {
      hass-logs = "journalctl -u home-assistant -f";
      ll = "ls -lha";
      nrs = "sudo nixos-rebuild switch";
    };
   #bashrcExtra = ''
   # fastfetch
   #'';


    # Extra commands to run when an interactive shell starts
    initExtra = ''
      # Custom greeting or logic
      echo "$(whoami) on Dell Optiplex"

      # Only run fastfetch if the shell is interactive
      if [[ $- == *i* ]]; then
        fastfetch
      fi
      
      # Example: Add a custom function
      function hass_backup() {
        tar -cvzf ~/hass-backup-$(date +%F).tar.gz /var/lib/hass
      }
    '';

    # Configure Bash history
    historyControl = [ "ignoredups" "ignorespace" ];
    historySize = 10000;
  };
}
