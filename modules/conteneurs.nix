# Conteneurs : Podman, sans démon et sans droits root.
{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # la commande « docker » appelle podman
  };
}
