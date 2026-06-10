# BIO410: Installation <img src="http://fac38ens.free.fr/images/Logo_UGA24.jpg" width=90 align="right">

## But

Ce script bash a pour objectif d'automatiser la préparation d'un Macintosh (ou PC-Linux) pour le suivi du cours **[BIO410](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI/parcours-biologie-2e-et-3e-annee-JB6ALBKO/ue-projet-en-biologie-computationnelle-bio410-MCOF4Q04.html) "Projet en biologie computationnelle"**.

Ce cours est proposé dans le programme de la seconde année de la [Licence Sciences de la vie](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI.html) ([Université Grenoble Alpes](https://formations.univ-grenoble-alpes.fr/fr/index.html)).

Ce script est toujours en développement et peut comporter des erreurs.\
Bien qu'il ne puisse pas causer de problèmes à votre ordinateur, utilisez-le en connaissance de cause.\
En cas de blocage, cesser son utilisation et expliquer le problème à un enseignant.

## Prérequis

- Il suffit d'avoir un Macintosh tournant sous une version récente de MacOS (à partir de Sequoia) ou un PC-Linux (Debian: [Ubuntu](https://www.ubuntu-fr.org), [Mint](https://linuxmint.com)), un accès au Terminal (localisé dans le dossier `/Applications/Utilitaires/` des Macs), et les droits administrateurs sur le compte utilisateur.

- Pour les Macs, les outills en ligne de commande de `Xcode` doivent être installés. Xcode peut être installé par la commande suivante à taper dans le terminal :

```
xcode-select --install
```

Note: Le lancement du script (voir Installation) proposera automatiquement l'installation des outils xcode s'ils sont absents.

- Pour les PC-linux, les outils `curl` et `git` doivent être installés. Les installations sont en principe prise en charge par la command `sudo apt-get`. Par exemple pour `curl` :

```
sudo apt-get curl
```

## Fonctionnement du script

1. Le script vérifie la présence de [homebrew](https://brew.sh/). En cas d'absence, brew est installé et la version affichée.
2. Puis le script vérifie la présence de [Visual Studio Code](https://code.visualstudio.com) (MicroSoft). En cas d'absence de l'application, le script installe par défaut VSCode de MicroSoft.
3. Enfin, python3 est installé, sa version affichée et un script python est créé et testé.
4. L'affichage final est présenté ci-dessous quand toutes les installations sont déjà présentes

![OK](img/script.png)

En cas d'échec, le script stoppe en indiquant l'étape bloquante et invite à revoir la configuration et à se rapprocher d'un enseignant pour de l'aide.

![OK](img/fail.png)

## Installation

1. Cloner le projet

- Dans une fenêtre du terminal, tapez les commandes suivantes (chaque ligne est validée par l'appuie sur la touche `Enter` ⏎)

```
git clone https://github.com/ThiGre38/BIO410Install.git
cd BIO410Install
```

- Si vous n'avez pas git sur votre machine, téléchargez le [lien suivant](https://github.com/ThiGre38/BIO410Install/archive/refs/heads/main.zip)
- Décompressez le fichier BIO410Install-main.zip
- Placez-vous dans le dossier BIO410Install-main
- Lancer le Terminal et poursuivez avec le point 2.

2. Lancer le script

Pour une installation standard, tapez (copiez) la commande suivante dans le terminal :

```
bash BIO410_install.sh
```

![InstallOK](img/InstallOK.png)

La commande `bash BIO410_install.sh -h` ou `--help` permet de lister les options possibles :

  Usage: bash BIO410Install.sh [options]
  Options:                                        
  --check, -c        check the installation
  --remove, -r       remove all Installations
  --help, -h         show this message
  --version, -v      display version info

  
La commande `bash BIO410_install.sh -v` ou `--version` donne les informations de version.

## Configuration de l'IDE

- Une invite propose ensuite à l'utilisateur de l'aider dans la configuration de l'IDE. En cas de refus, le script quitte.
- Si vous demandez d'effectuer la configuration à la fin de l'installation, le script lance l'application VSCode automatiquement

![ouverture](img/vscode.png)

- Une liste d'actions à mener est affichée pour terminer la configuration de l'IDE.
- Quelques copies d'écran sont disponibles ci-dessous pour illustrer cette liste d'actions:

En conservant le terminal ouvert, lancer l'IDE en double-cliquant sur son icône dans le dossier `Applications/`.

![1](img/1starting.png)

- Cliquez l'icône des fichiers en haut à gauche de la barre d'outils (voir cercle)
- Cliquez ensuite le bouton "Open Folder"
- Naviguez jusqu'au dossier "BIO410_Install" contenant ce script et validez

![2](img/2open.png)

- Cochez la case "Trust the authors of all files in the parent folder"
- Validez en cliquant sur le bouton "Yes, I trust the authors"

![3](img/3autoriseb.png)

- Ouvrir le fichier "my_first_script.py", créé par le script bash, en double-cliquant
- Validez la fenêtre proposant l'installation de l'extension python qui s'affiche dans le coin inférieur droit de la fenêtre principale

![pythonext](img/4ouvre.png)

- Validez en cliquant le bouton "Install"

- Enfin cliquez le bouton "run" (en forme de triangle) visible maintenant sur la ligne du nom du script comme indiqué dans la figure suivante

![5](img/5run.png)

**Bravo, l'installation est complète**


## Dépannage

## Vérification / Suppression / réinstallation

1. Vérification des logiciels installés

```
bash BIO410_install.sh --check
```
![check](img/check410.png)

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

Il faudra également éditer les fichiers `~/.zshrc` ou `~/.bashrc` afin de retirer ou commenter toute référence à brew (à adapter si votre shell est différent tcsh, fish, etc).

## Copyright

Thierry Gautier\
Université Grenoble Alpes\
2026

<img src="http://fac38ens.free.fr/images/Logo_UGA24.jpg" width=75 align="right">

CC BY-NC-SA 4.0, please see the [licence file](LICENCE.md)
