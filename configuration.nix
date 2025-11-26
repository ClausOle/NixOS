# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./rstudio.nix
      <home-manager/nixos>
    ];

#  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;	
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # Network
  networking.hostName = "nixos-claus";
  networking.networkmanager.enable = true;

  home-manager.users.claus = import ./home.nix;
  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  # networking.networkmanager.enable = true;
  # services.bluetooth.enable = true;
   time.timeZone = "Europe/Oslo";

  #Computer config

  services.power-profiles-daemon.enable = false;
  services.thermald.enable = true;
  powerManagement.enable = true;
  
 # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "nb_NO.UTF-8";
    LC_IDENTIFICATION = "nb_NO.UTF-8";
    LC_MEASUREMENT = "nb_NO.UTF-8";
    LC_MONETARY = "nb_NO.UTF-8";
    LC_NAME = "nb_NO.UTF-8";
    LC_NUMERIC = "nb_NO.UTF-8";
    LC_PAPER = "nb_NO.UTF-8";
    LC_TELEPHONE = "nb_NO.UTF-8";
    LC_TIME = "nb_NO.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  
  services.desktopManager.plasma6.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true; # recommended for most users
    xwayland.enable = true; # Xwayland can be disabled.
  };
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "no";
    variant = "";
  };


  # Configure console keymap
  console.keyMap = "no";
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
    jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.claus = {
    isNormalUser = true;
    description = "Claus";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  users.users.nimzo = {
    isNormalUser = true;
    description = "Nimzo";
    extraGroups = [ "networkmanager" "wheel" ];
  };
	programs.firefox.enable = true;
   environment.systemPackages = with pkgs ;[
	gnumake
	gcc
	brightnessctl
	libreoffice #office like 
	rofi-wayland-unwrapped
	wget
	hyprlock #hyprland
	hypridle #hyperland
	hyprsunset #hyprland
	kitty #Terminal
	waybar #The status bar
	fastfetch #just fun
	hyprpaper #hyprland
	nerd-fonts.jetbrains-mono
	blueman # Bluetooth 
	zotero
	git # for github 
 	btop #information 
	wofi # Menu
	which
	nix-prefetch-github
	obsidian # note taking 
	blueberry
	vintagestory # Game
	yazi # File manager
	neovim #editor
    	accountsservice #For login picture
	zip #for making zip files
	home-manager
	(python3.withPackages (python-pkgs: with python-pkgs; [
      pandas
      requests
 	]))
   ];
    #For Vintage story
    nixpkgs.config.permittedInsecurePackages = [
    "dotnet-runtime-7.0.20"
  ];
# Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:
   services.openssh.enable = true;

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
  system.stateVersion = "25.05";

}
