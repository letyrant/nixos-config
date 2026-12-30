# Applications. Pour en ajouter une : https://search.nixos.org/packages
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Études
    obsidian
    texliveMedium
    (python3.withPackages (
      ps: with ps; [
        astropy
        jupyterlab
        matplotlib
        numpy
        pandas
        scipy
      ]
    ))

    # Musique
    deezer-desktop # client non officiel
    spotify

    # Communication
    discord
    zapzap # WhatsApp, client non officiel

    # En attente (voir DECISIONS.md) : zotero, zen, adastra
  ];

  programs.firefox.enable = true; # en attendant le choix pour Zen

  programs.vscode = {
    enable = true;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      james-yu.latex-workshop
      jnoortheen.nix-ide
      ms-python.python
      ms-toolsai.jupyter
    ];
  };
}
