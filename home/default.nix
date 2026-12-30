# Réglages personnels de Louis, gérés par Home Manager.
{
  imports = [
    ./applications.nix
    ./bureau.nix
  ];

  programs.bash.enable = true;
  programs.git.enable = true; # nom et adresse : à compléter par Louis

  # Même règle que system.stateVersion : ne pas changer lors des mises à jour.
  home.stateVersion = "26.11";
}
