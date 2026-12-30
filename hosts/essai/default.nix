# Machine virtuelle d'essai. Rien ici ne concerne la future vraie machine.
{ modulesPath, ... }:
{
  imports = [
    (modulesPath + "/virtualisation/qemu-vm.nix")
    ../../modules/base.nix
    ../../modules/bureau.nix
    ../../modules/conteneurs.nix
    ../../modules/jeux.nix
    ../../modules/utilisateur.nix
  ];

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "essai";

  virtualisation = {
    memorySize = 4096; # Mio
    cores = 4;
    diskSize = 20480; # taille maximale du disque virtuel, en Mio
    qemu.options = [ "-vga none -device virtio-vga" ];
  };

  # SÉCURITÉ, à relire : ouverture de session sans mot de passe, dans la VM seulement.
  # Cela évite d'écrire un mot de passe dans le dépôt.
  services.greetd.settings.initial_session = {
    user = "louis";
    command = "uwsm start -e -D Hyprland hyprland.desktop";
  };

  # Version de NixOS à la première installation. Ne pas la changer lors des mises à jour.
  system.stateVersion = "26.11";
}
