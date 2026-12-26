# Décisions

## Prises

- 2026-12-26 : bureau Hyprland. Raison : demande de Louis.
- 2026-12-26 : configuration modulaire, versionnée avec git. Raison : claire, reproductible, maintenable seul.
- 2026-12-26 : données stockées uniquement sur labrat01, pour l'instant. Raison : règle de Louis.

## Questions ouvertes

- Machine, architecture, carte graphique, NixOS installé ou non, version.
- Flake ou canaux classiques.
- Home Manager ou non.
- Conteneurs : sens de « comme celui-ci », Docker ou Podman.
- Client WhatsApp, client Deezer.
- Zen : absent de nixpkgs 26.11, source à choisir.

## Logiciels prévus

Index officiel du canal nixos-26.11 consulté le 2026-12-26. Présence vérifiée, rien n'a été construit.

- Études : `obsidian` (non libre), `zotero`, `texliveMedium` ou `texliveFull`, `python3`, `vscode` (non libre) ou `vscodium`. Jupyter : `jupyter` ou `python3Packages.jupyterlab`.
- Musique : `spotify` (non libre, pas d'aarch64), `deezer-desktop` (non officiel, non libre) ou `deezer-enhanced` (non officiel).
- Communication : `discord` (non libre, pas d'aarch64), `zapzap` ou `whatsapp-electron` (WhatsApp, non officiels).
- Jeu, module séparé : options `programs.steam.enable`, `programs.gamemode.enable`, `programs.gamescope.enable`.
- Conteneurs, module séparé : options `virtualisation.docker.enable`, `virtualisation.podman.enable`, `virtualisation.oci-containers.containers`.
- Bureau : options `programs.hyprland.enable`, `programs.hyprland.withUWSM`.
- Navigateur Zen : flake communautaire https://github.com/0xc000022070/zen-browser-flake (non audité).
