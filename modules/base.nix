# Socle commun à toutes les machines : langue, clavier, réseau, Nix.
{ lib, pkgs, ... }:
{
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "fr_FR.UTF-8";
  console.keyMap = "fr";
  services.xserver.xkb.layout = "fr"; # sert aussi de référence hors de X11

  networking.networkmanager.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Paquets non libres : seuls ceux de cette liste sont acceptés.
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "deezer-desktop"
      "discord"
      "discord-unwrapped"
      "obsidian"
      "spotify"
      "steam"
      "steam-unwrapped"
      "vscode"
    ];

  environment.systemPackages = with pkgs; [
    curl
    git
    vim
  ];
}
