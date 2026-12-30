# Bureau côté utilisateur : Hyprland, terminal, barre, lanceur, notifications.
{ pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    # Hyprland est déjà installé par modules/bureau.nix.
    package = null;
    portalPackage = null;
    systemd.enable = false; # UWSM s'en charge
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
  };
  programs.fuzzel.enable = true;
  programs.waybar = {
    enable = true;
    systemd.enable = true;
  };
  services.mako.enable = true;
  services.hyprpolkitagent.enable = true; # fenêtre de demande de mot de passe

  home.packages = with pkgs; [
    brightnessctl
    grim # capture d'écran
    slurp # sélection d'une zone
    wl-clipboard
  ];
}
