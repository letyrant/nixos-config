# Bureau : Hyprland, écran de connexion, son, polices.
# Les raccourcis et l'apparence sont dans home/hyprland.lua.
{ config, lib, pkgs, ... }:
{
  programs.hyprland = {
    enable = true;
    withUWSM = true; # Hyprland est lancé et arrêté proprement par systemd
  };

  # SÉCURITÉ, à relire : écran de connexion (module NixOS greetd, interface tuigreet).
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings.default_session.command = lib.concatStringsSep " " [
      (lib.getExe pkgs.tuigreet)
      "--time"
      "--remember"
      "--sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions"
    ];
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];
}
