# BIO410: Script d'installation pour MacOS

## But

Ce script bash a pour objectif d'automatiser la préparation d'un Macintosh pour le suivi du cours **[BIO410](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI/parcours-biologie-2e-et-3e-annee-JB6ALBKO/ue-projet-en-biologie-computationnelle-bio410-MCOF4Q04.html) "Projet en biologie computationnelle"**.

Ce sours est proposé dans le programme de seconde année de la [Licence Sciences de la vie](https://formations.univ-grenoble-alpes.fr/fr/catalogue-2021/licence-XA/licence-sciences-de-la-vie-IAIB1MEI.html)[Université Grenoble Alpes](https://formations.univ-grenoble-alpes.fr/fr/index.html).

## Prérequis

Il suffit d'avoir un Macintosh tournant sous une version récente de MacOS (à partir de Sequoia), un accès au terminal (localisé dans le dossier `/Applications/Utilitaires/`), et les droits administrateurs sur le compte utilisateur.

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
2. Lancer le script

Pour une installation standard, tapez la commande suivante:

```
bash BIO410_install.sh
```

Pour installation VSCodium à la place de VSCode, ajouter l'option 'vscodium' :

```
bash BIO410Install --codium
```

La commande `bash BIO410Install -h` ou `--help` permet de lister les options possibles :

  Usage: bash BIO410Install.sh [options]
  Options:                                        
  --codium    install VSCodium instead of VSCode
  --remove    remove all Installation   
  --help, -h  Show this message

## Configuration de VSCode/Codium

Une invite propose ensuite à l'utilisateur de l'aider dans la configuration de VSCode/Codium. En cas de refus, le script quitte.

Sinon, une liste d'actions à mener est affichée pour terminer la configuration de VSCode/Codium.

Quelques copies d'écran sont disponibles ci-dessous pour illustrer cette liste d'actions:

 En conservant le terminal ouvert, lancer VSCode/Codium en double-cliquant sur son icône dans le dossier `Applications/`.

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

1[4](img/4ouvre.png)

- Enfin cliquez le bouton 'run' (en forme de triangle) visible maintenant sur la ligne du nom du script comme indiqué dans la figure suivante

![5](img/5run.png)

** Bravo, l'installation est complète **


## Dépannage

## Suppression / réinstallation

1. Suppression de python3

```
brew remove python
```

2. Suppression de VSCode/Codium

Les dossiers et fichiers suivants seront effacés
/Applications/Visual Studio Code.app/
/Users/thierrygautier/Library/HTTPStorages/com.microsoft.VSCode
/Users/thierrygautier/Library/Preferences/ByHost/com.microsoft.VSCode.ShipIt.FDF26271-C31D-593D-A810-88CE7D4C1BA2.plist
/Users/thierrygautier/Library/Preferences/com.microsoft.VSCode.plist
/var/folders/j7/_zcq0tqd19sbh37bxqbj23z80000gn/C/com.microsoft.VSCode

3. [Suppression de brew](https://www.slingacademy.com/article/how-to-completely-uninstall-homebrew-and-remove-all-its-files/)


```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/uninstall.sh)"
```

## Copyright
