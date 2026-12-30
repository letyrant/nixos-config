# Décisions

## Prises

- 2026-12-26 : bureau Hyprland. Raison : demande de Louis.
- 2026-12-26 : configuration modulaire, versionnée avec git. Raison : claire, reproductible, maintenable seul.
- 2026-12-26 : données stockées uniquement sur labrat01, pour l'instant. Raison : règle de Louis.
- 2026-12-30 : premier essai en machine virtuelle, avant toute installation sur disque. Raison : choix de Louis ; permet d'essayer sans toucher aux disques.

## Questions ouvertes

- Machine hôte de la VM, architecture, carte graphique, logiciel de virtualisation, version de NixOS.
- Flake ou canaux classiques.
- Home Manager ou non.
- Conteneurs : sens de « comme celui-ci », Docker ou Podman.
- Client WhatsApp, client Deezer.
- Zotero : `zotero` 10.0.10 refusé par défaut en 26.11 (dépend de Firefox ESR 140, en fin de vie depuis le 2026-10-13). Options : attendre la version 11 (https://github.com/NixOS/nixpkgs/issues/605887), Flatpak, ou exception de sécurité explicite.
- Zen : absent de nixpkgs 26.11, source à choisir.

## Logiciels prévus

Index officiel du canal nixos-26.11 consulté le 2026-12-26. Évaluation Nix réussie le 2026-12-26 (x86_64, commit a70507a5bf7d) sauf Zotero, texliveFull, python3 seul et Zen, non évalués ou refusés. Rien n'a été construit.

- Études : `obsidian` (non libre), `zotero` (bloqué, voir questions ouvertes), `texliveMedium` ou `texliveFull`, `python3`, `vscode` (non libre) ou `vscodium`. Jupyter : `jupyter` ou `python3Packages.jupyterlab`.
- Musique : `spotify` (non libre, pas d'aarch64), `deezer-desktop` (non officiel, non libre) ou `deezer-enhanced` (non officiel).
- Communication : `discord` (non libre, pas d'aarch64), `zapzap` ou `whatsapp-electron` (WhatsApp, non officiels).
- Jeu, module séparé : options `programs.steam.enable`, `programs.gamemode.enable`, `programs.gamescope.enable`.
- Conteneurs, module séparé : options `virtualisation.docker.enable`, `virtualisation.podman.enable`, `virtualisation.oci-containers.containers`.
- Bureau : options `programs.hyprland.enable`, `programs.hyprland.withUWSM`.
- Navigateur Zen : flake communautaire https://github.com/0xc000022070/zen-browser-flake (non audité).
