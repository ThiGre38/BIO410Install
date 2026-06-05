# BIO410: Installation <img src="http://fac38ens.free.fr/images/Logo_UGA24.jpg" width=90 align="right">

## But

Ce script bash a pour objectif d'automatiser la préparation d'un Macintosh pour le suivi du cours **[BIO410](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI/parcours-biologie-2e-et-3e-annee-JB6ALBKO/ue-projet-en-biologie-computationnelle-bio410-MCOF4Q04.html) "Projet en biologie computationnelle"**.

Ce sours est proposé dans le programme de seconde année de la [Licence Sciences de la vie](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI.html)[Université Grenoble Alpes](https://formations.univ-grenoble-alpes.fr/fr/index.html).

Ce script est toujours en développement et peut entraîner des disfonctionnements. Utilisez-le en connaissance de cause.

## Prérequis

Il suffit d'avoir un Macintosh tournant sous une version récente de MacOS (à partir de Sequoia), un accès au Terminal (localisé dans le dossier `/Applications/Utilitaires/`), et les droits administrateurs sur le compte utilisateur.

Les outills en ligne de commande de Xcode doivent être installés. Ceci est réalisé par la commande suivante à taper dans le terminal :

```
xcode-select --install
```

Note: Le lancement du script (voir Installation) proposera automatiquement l'installation des outils xcode s'ils sont absents.

## Fonctionnement du script

1. Le script vérifie la présence de [homebrew](https://brew.sh/). En cas d'absence, brew est installé et la version affichée.
2. Puis le script vérifie la présence soit de [Visual Studio Code](https://code.visualstudio.com) (MicroSoft) ou de [VSCodium](https://vscodium.com). En cas d'absence des deux applications, le script installe par défaut VSCode de MicroSoft. Une option permet de choisir VSCode (voir plus loin).
3. Enfin, python3 est installé, sa version affichée et un script python est créé et testé.

4. L'affichage final est présenté ci-dessous quand toutes les installations sont déjà présentes

![OK](img/script.png)

En cas d'échec, le script stoppe en indiquant l'étape bloquante et invite à revoir la configuration et à se rapprocher d'un enseignant pour de l'aide.

![OK](img/fail.png)

## Installation principale

1. Cloner le projet

```
git clone https://github.com/ThiGre38/BIO410Install.git
cd BIO410Install
```

- Si vous n'avez pas git d'installer sur votre machine, télécharger le [lien suivant](https://github.com/ThiGre38/BIO410Install/archive/refs/heads/main.zip)
- Décompressez le fichier BIO410Install-main.zip
- Placez-vous dans le dossier BIO410Install-main
- Lancer le Terminal (`/Applications/Utilitaires/Terminal.app`) et poursuivez avec le point 2.

2. Lancer le script

Pour une installation standard (avec MicroSoft VSCode comme IDE), tapez (copiez) la commande suivante:

```
bash BIO410_install.sh
```

Pour une vérification complète de l'installation, ajouter l'option '--check' :

```
bash BIO410_install.sh --codium
```

La commande `bash BIO410_install.sh -h` ou `--help` permet de lister les options possibles :

  Usage: bash BIO410Install.sh [options]
  Options:                                        
  --check, -c        check the installation
  --remove, -r       remove all Installations
  --help, -h         show this message
  --version, -v      display version info

  
La commande `bash BIO410_install.sh -v` ou `--version` donne les informations de version.

## Configuration de l'IDE

Une invite propose ensuite à l'utilisateur de l'aider dans la configuration de l'IDE. En cas de refus, le script quitte.

Sinon, une liste d'actions à mener est affichée pour terminer la configuration de l'IDE.

Quelques copies d'écran sont disponibles ci-dessous pour illustrer cette liste d'actions:

 En conservant le terminal ouvert, lancer l'IDE en double-cliquant sur son icône dans le dossier `Applications/`.

![1](img/1starting.png)

- Cliquez l'icône des fichiers en haut à gauche de la barre d'outils (voir cercle)
- Cliquez ensuite le bouton "Open Folder"
- Naviguez jusqu'au dossier "BIO410_Install" contenant ce script et validez

![2](img/2open.png)

- Cochez la case "Trust the authors of all files in the parent folder"
- Validez en cliquant sur le bouton "Yes, I trust the authors"

![3](img/3autorise.png)

- Ouvrir le fichier "my_first_script.py", créé par le script bash, en double-cliquant
- Validez la fenêtre proposant l'installation de l'extension python qui s'affiche dans le coin inférieur droit de la fenêtre principale
- Validez en cliquant le bouton 'Install'

![4](img/4ouvre.png)

- Enfin cliquez le bouton 'run' (en forme de triangle) visible maintenant sur la ligne du nom du script comme indiqué dans la figure suivante

![5](img/5run.png)

** Bravo, l'installation est complète **


## Dépannage

## Vérification / Suppression / réinstallation

1. Vérification des logiciels installés

```
bash BIO410_install.sh --check
```

2. Suppression de python3/VSCode/Brew

```
bash BIO410_install.sh --remove
```

Les dossiers et fichiers relatifs aux programmes sélectionnés seront effacés après accord de l'utilisateur.

4. [Suppression de brew](https://www.slingacademy.com/article/how-to-completely-uninstall-homebrew-and-remove-all-its-files/)

La suppression complète de brew peut nécessiter de recourir à une commande spécifique

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/uninstall.sh)"
```

Il faudra également éditer les fichiers .zshrc ou .bashrc afin de retirer ou commenter toute référence à brew.

## Copyright

Thierry Gautier\
Université Grenoble Alpes\
2026

<img src="http://fac38ens.free.fr/images/Logo_UGA24.jpg" width=75 align="right">

CC BY-NC-SA 4.0, please see the [licence file](LICENCE.md)
