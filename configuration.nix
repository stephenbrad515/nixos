# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

let
  home-manager = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/release-25.11.tar.gz;
in


{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      (import "${home-manager}/nixos")
    ];

  #Enable Flakes
#  nix.settings.experimental-features = [ "nix-command" "flakes" ];


  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.sbradbury = import ./home.nix;

  #Digirig Mobile serial to audio interface
  services.udev.extraRules = ''
   #Digirig CP210x Serial interface
##   SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", \
  ##   SYMLINK+="ttyDigiRigMobile", GROUP="dialout", MODE="0660"

  #Digirig Mobile USB Audio
#  SUBSYSTEM=="sound", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", ATTRS{idType}=="generic", \
##  SUBSYSTEM=="sound", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", \
  ##  ACTION=="add", ATTR{id}="DR_Mobile", GROUP="audio", MODE="0660", SYMLINK+="digirig-mobile"

  #Digirig Lite serial to audio interface
##   SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0d8c", ATTRS{idProduct}=="0012", \
  ##   SYMLINK+="ttyDigiRigLite", GROUP="dialout", MODE="0660"

  #Digirig Lite USB Audio
#  SUBSYSTEM=="sound", ATTRS{idVendor}=="0d8c", ATTRS{idProduct}=="0012", ATTRS{idType}=="hid", \
##  SUBSYSTEM=="sound", ATTRS{idVendor}=="0d8c", ATTRS{idProduct}=="0012", \
  ##  ACTION=="add", ATTR{id}="DR_LITE", GROUP="audio", MODE="0660", SYMLINK+="digirig-lite"


 '';

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos-flakes-01"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  #Enable sshd
  services.openssh.enable = true;

  #ALSA persistence
  hardware.alsa.enablePersistence = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;


#extraConfig.pipewire."10-digirig-policy.conf" = {
#      "alsa.monitor.rules" = [
#        {
#          matches = [
#            { "device.vendor.id" = "0dbc"; "device.product.id" = "0012"; } #DigiRig
#          ];
#          actions = {
#            update-props = {
#              #Do NOT disable the node
#              "priority.session" = 0;
#              "priority.driver" = 0;
#              "media.class" = "Audio/Unknown";
#             };
#           };
#         }
#       ];
#     };
   };

    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;


  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.sbradbury = {
    isNormalUser = true;
    description = "sbradbury";
    extraGroups = [ "networkmanager" "wheel" "dialout"];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Prolong sudo timeout
  security.sudo = {
     enable = true;
     extraConfig = "Defaults timestamp_timeout=30";
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  vim vscode librewolf curl python3 wget thunderbird tmux direwolf git gcc cmake alsa-utils hamlib gpsd socat bluez fastfetch 
    wsjtx wsjtz gridtracker2 wine winetricks htop usbutils rclone pulseaudio udev xastir vlc bat btop ghostty tealdeer xclip

  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?



#  systemd.services.direwolf = {
#  description = "Start Direwolf in a detached tmux session";
    
    # Ensure the service starts after the network is up
#    after = [ "network.target" ];
#    wantedBy = [ "multi-user.target" ];

#    serviceConfig = {
#      Type = "forking";
#      User = "sbradbury";


      # We use a subshell to start tmux and then immediately grab the PID 
      # of the tmux server process to write it to the PIDFile.
#      ExecStart = ''
#        ${pkgs.bash}/bin/bash -c " \
#          ${pkgs.tmux}/bin/tmux new-session -d -s direwolf '/run/current-system/sw/bin/direwolf -t o -c /home/sbradbury/dotfiles/direwolf/direwolf_VHF.conf' && \
#          ${pkgs.tmux}/bin/tmux display-message -p '#{pid}' > /home/sbradbury/direwolf-tmux.pid \
#        "
#      '';

      # Define the PIDFile location so systemd knows where to look
#      PIDFile = "/home/sbradbury/direwolf.pid";

#      ExecStop = "${pkgs.tmux}/bin/tmux kill-session -t direwolf";







      # 1. Kill any existing session named 'direwolf' to prevent conflicts on restart
      # 2. Create a new detached session named 'direwolf' running the btop command
##      ExecStart = "${pkgs.tmux}/bin/tmux new-session -d -s direwolf '/run/current-system/sw/bin/direwolf -t o -c /home/sbradbury/dotfiles/direwolf/direwolf_VHF.conf'";
      
      # Clean up the session when the service stops
##      ExecStop = "${pkgs.tmux}/bin/tmux kill-session -t direwolf";
      
#      Restart = "on-failure";
#      RemainingAfterExit = "yes";    };
#  };
}




