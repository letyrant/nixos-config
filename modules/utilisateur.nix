# Compte de Louis et branchement de Home Manager.
{
  # SÉCURITÉ, à relire : « wheel » donne accès à sudo.
  # Aucun mot de passe ici : sur une vraie machine, il se définit avec « passwd ».
  users.users.louis = {
    isNormalUser = true;
    description = "Louis";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  home-manager = {
    useGlobalPkgs = true; # mêmes paquets et mêmes règles que le système
    useUserPackages = true;
    users.louis = ../home;
  };
}
