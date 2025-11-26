{ config, pkgs, ... }:

{
  # Let Home Manager manage itself
  programs.home-manager.enable = true;
  home.enableNixpkgsReleaseCheck = false;

  # Basic info about your user
  home.username = "claus";
  home.homeDirectory = "/home/claus";

  # Home Manager version (should match your NixOS version)
  home.stateVersion = "25.05";

  # Packages you want installed for your user
  home.packages = with pkgs; [
    # Add packages here
  ];

  # Programs with configuration
  programs.git = {
    enable = true;
    settings = {
      user.name = "ClausOle";
      user.email = "klausole@outlook.com";
    };
  };  # Your dotfiles and configs will go here

  # Hyprland configuration files
home.file.".config/hypr/hyprland.conf".source = ./hypr/hyprland.conf;
home.file.".config/hypr/hypridle.conf".source = ./hypr/hypridle.conf;
home.file.".config/hypr/hyprlock.conf".source = ./hypr/hyprlock.conf;
home.file.".config/hypr/hyprpaper.conf".source = ./hypr/hyprpaper.conf;
home.file.".config/hypr/hyprsunset.conf".source = ./hypr/hyprsunset.conf;
home.file.".config/hypr/house_island.jpeg".source = ./hypr/house_island.jpeg;
}
