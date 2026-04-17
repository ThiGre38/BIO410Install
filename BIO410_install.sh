#!/bin/bash
#: Title       : BIO410_Install
#: Date        : 2026-01-23
#: Updated     : 2026-04-13
#: Author      : Thierry Gautier <tgauti@free.fr>
#: Version     : 1.5
#: Description : Automatize a Macintosh for the BIO410 "Projet en biologie computationnelle" Practical.
#: Usage       : bash BIO410_Install.sh [options]
#: Options     : --codium, --zed, --remove, --help, --version

############# PARAMETERS SECTION ###############

# tell the script to exit immediately on any error rather than continuing to
# the next command after the command with the error
set -e

# print each command being executed
# set -x

# TO CHECK AND USE
# set -euo pipefail

# Colors for status messages
VERSION=1.2b
RED='\033[1;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

VSCODE='visual-studio-code'
REMOVE=false

# tell the script to exit when you press ctrl-c
trap "exit" INT

############### FUNCTIONS SECTION #############

function quiet() {
    # run a command without any output
    "$@" &>/dev/null
}

function exists() {
    # run the quiet command to test for presence
    quiet command -v "$@"
}
function title_sup(){
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#              ${YELLOW}AUTOMATIC CONFIGURATION            ${BLUE}#${NC}"
echo -e " ${BLUE}#                ${YELLOW}of MacOS and Linux               ${BLUE}#${NC}"
echo -e " ${BLUE}#                    ${YELLOW}for BIO410                   ${BLUE}#${NC}"
echo -e " ${BLUE}#         ${GREEN}®2026 TG - UFR chimie biologie          ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}"
}
function title_inf(){
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#${NC} This script will test your machine and install  ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - brew: a package manager                 ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - an IDE: VSCode from MicroSoft           ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - Python 3: a scientific coding langage   ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}Follow the instructions that will appear       ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}on your screen...                              ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}
function title_usage() {
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}# ${YELLOW}Usage${NC}: bash BIO410Install.sh [options]          ${BLUE}#${NC}"
echo -e " ${BLUE}# ${YELLOW}Options${NC}:                                        ${BLUE}#${NC}"
#echo -e " ${BLUE}#${NC} --codium       install VSCodium as IDE          ${BLUE}#${NC}"
#echo -e " ${BLUE}#${NC} --zed          install Zed as IDE               ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --remove       ${RED}remove all Installations         ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --help, -h     Show this message                ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --version, -v  Display version info             ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}

# Install VSCode or VSCodium according to user request
function install_app(){
   if test -d "$FILE_LOC";then
       true
   else
       echo -e "\n       ${CYAN}>>>>>>> Installation de $1...${NC}"
       brew install --cask $1
       echo -e "\n             ${GREEN}>${NC} $1 is installed."
   fi
   echo -e "\n             ${GREEN}>${NC} $1 is installed."
}


# Suppression of the installed programs (brew-VSCode/VSCodium/python3)
function complete_remove(){

    title_sup
    SUPP=0
    echo -e "${RED} >>>>>>> ATTENTION : Do you want to uninstall? <<<<<<<${NC}"
    while true; do
	    read -p "Removing the set up? (yes/no) " yn
	    case $yn in
	       [Yy]* ) SUPP=false; break;;
	       [Nn]* ) SUPP=true; break;;
	       * ) echo " > Please answer by typing [y]es or [n]o.";;
	    esac
	done

# Beginning of removal
    if $SUPP;then
        echo -e "\n       ${GREEN}No changes were made.${NC}"
        echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"
        exit 0
    else
        echo -e "\n ${MAGENTA} >>>>>>>>>>>>${NC} ${RED} REMOVAL REQUESTED ${NC}"
        echo -e "\n       ${RED}>>>>>>> Removing python?${NC}"
        while true; do
	        read -p "       Ready to start? (yes/no) " yn
	        case $yn in
	            [Yy]* ) echo -e "             ${RED}>${NC} Ok, removing python...";
						#echo "REMOVING!"
						brew remove python #brew remove python;
                        break;;
	            [Nn]* ) echo -e "             ${RED}>${NC} Ok, leaving python"; break;;
                    * ) echo "             Please answer by typing [y]es or [n]o.";;
            esac
        done
        echo -e "\n       ${RED}>>>>>>> Removing VScode?${NC}"
        while true; do
	        read -p "       Ready to start? (yes/no) " yn
	        case $yn in
	            [Yy]* ) echo -e "             ${RED}>${NC} Ok, removing VSC..."; VSC=1; break;;
	            [Nn]* ) echo -e "             ${RED}>${NC} Ok, leaving VSC"; VSC=0; break;;
                    * ) echo "             Please answer by typing [y]es or [n]o.";;
            esac
        done
        if [ "$VSC" == 1 ];then
            if test -d "/Applications/Visual Studio Code.app"; then
                #echo "REMOVING VSCode"
                brew remove ${VSCODE} # brew remove visual-studio-code
            else
                echo "VSCode was not found on this machine."
            fi
            #if test -d "/Applications/VSCodium.app"; then
            #    echo "REMOVING VSCodium" # brew remove vscodium
            #fi
        fi

        echo -e "\n       ${RED}>>>>>>> Removing brew?${NC}"
        while true; do
	        read -p "       Ready to start? (yes/no) " yn
	        case $yn in
	            [Yy]* ) echo -e "             ${RED}>${NC} Ok, removing brew...";
                        #echo "REMOVING BREW"
                        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/uninstall.sh)";
                        break;;
	            [Nn]* ) echo -e "             ${RED}>${NC} Ok, leaving brew"; break;;
                    * ) echo "             Please answer by typing [y]es or [n]o.";;
            esac
        done
        echo -e "\n ${MAGENTA} >>>>>>>>>>>>${NC} ${RED} REMOVAL FINISHED ${NC}"
    fi

    echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"
    exit 0
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        #--codium) VSCODE='vscodium' ;;
        -r|--remove) complete_remove ;;
        -h|--help) title_sup; title_usage; exit 0 ;;
        -v|--version) echo -e "\n${BLUE}NewYearArchitecture${NC}: version ${VERSION}\n\tTG®2026\n"; exit 0;;
        *) echo "Option non reconnue: $1" >&2; title_usage; exit 1 ;;
    esac
    shift
done

############# MAIN CODE SECTION #########
title_sup
title_inf

# Testing the environnement (MacOS or Linux)
# TODO : Windows

echo -e " ${MAGENTA} 1.>>>>>>>>>>>${NC} Detecting environment."
# Initialise variables
unameResult=`uname -s`
isMacOS=false
isLinux=false
proc=` uname -m`
if [[ "$unameResult" == 'Darwin' ]]; then isMacOS=true
     echo -e "             ${GREEN}>${NC} Script launched on MacOS"
     echo "             Processor: ${proc}"
     OSV=`sw_vers 2>/dev/null | awk '/ProductVersion/ { print $2 }'`
     echo -e "             OS version: ${OSV}"
elif [[ "$unameResult" == 'Linux' ]]; then isLinux=true
     echo -e "             ${GREEN}>${NC} Script launched on Linux"
     echo "             Processor: ${proc}"
     OSV=`uname -o`
     OSR=`uname -r`
     echo -e "             OS version: ${OSV}, ${OSR}"
     echo -e "\n     ${YELLOW}WARNING: This environment is not yet supported.${NC}"
     echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
     echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"; exit 0
else echo -e "\n             ${RED}> ERROR: Insupported environment."
     echo -e "\n ${RED} >>>>>>>>>>> This script works only on MacOS and Linux.${NC}"
     echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
     echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"; exit 1
fi


# set up package management
echo -e "\n ${MAGENTA} 2.>>>>>>>>>>>${NC} Set up package management."

if [[ $isMacOS || $isLinux ]]; then
   if ! exists brew; then
        echo -e "       ${CYAN}>>>>>>> Installation de brew${NC}"
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ${HOME}/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
       if ! exists brew; then
           echo -e "\n ${RED} >>>>>>>>>>> Brew installation failed${NC}"
           echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
           echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
           exit 1
        fi
   else echo -e "             ${GREEN}>${NC} brew is installed."
        brew_version=`brew --version`
        echo "             version: ${brew_version}"
   fi
fi

####### TODO ######
####### Case isLinux

# If MacOs, then install app according to user selection
if $isMacOS; then

    if [[ ${VSCODE} = "visual-studio-code" ]];then
        FILE_LOC="/Applications/Visual Studio Code.app"
        app="visual-studio-code"
        install_app ${app}
    elif [[ ${VSCODE} = "vscodium" ]];then
        FILE_LOC="/Applications/VSCodium.app"
        app="vscodium"
        install_app ${app}
    else
        echo -e "\n ${RED} >>>>>>>>>>> Invalid option.${NC}"
        exit 1
    fi
fi

# Install python3 for MacOS
if exists python3; then
        echo -e "             ${GREEN}>${NC} Python is installed."
    else
        echo -e "       ${CYAN}>>>>>>> Installation de Python3"
        brew install python
        echo -e "             ${GREEN}>${NC} Python3 installed."
fi

# Display python version
if exists python3; then
    python_version=`python3 --version`
    echo -e "             version: ${python_version}"
fi

# Machine is correctly set up
echo -e "\n       ${CYAN}>>>>>>> Your machine is set up.${NC}"

# Testing python with a basic script
echo -e "\n ${MAGENTA} 3.>>>>>>>>>>>${NC} Testing the new set up."
echo -e "       ${CYAN}>>>>>>> Creating a basic python script:${NC}\n"

# creating the python script
cat << 'EOF' > my_first_script.py
#!/usr/bin/env python3
print("Hello world!")
EOF

# Displaying the script
cat my_first_script.py

# Executing the script
echo -e "\n       ${CYAN}>>>>>>> Executing the script:${NC}"
if exists python3; then
    echo "python3 my_first_script.py"
    python3 my_first_script.py
    # if it displays properly
    echo -e "\n ${MAGENTA} 4.>>>>>>>>>>>${NC} Python3 is working\n."
else # Failure
    echo -e "\n ${RED} >>>>>>>>>>> Python3 installation failed${NC}"
    echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
    echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
    exit 1
fi

# End of set up
echo -e "       ${CYAN}>>>>>>> End of Installations.${NC}\n"

# Code/Codium configuration
echo -e "\n ${MAGENTA} 5.>>>>>>>>>>>${NC} VSCode/VSCodium configuration."
echo -e "\n       ${CYAN}>>>>>>> Do you want to start the configuration ?${NC}"

while true; do
	read -p "       Ready to start? (yes/no) " yn
	case $yn in
	    [Yy]* ) echo -e "             ${GREEN}>${NC} Ok, starting the configuration..."; CONF=1; break;;
	   [Nn]* ) echo -e "             ${GREEN}>${NC} Ok, skipping the configuration!"; CONF=0; break;;
       * ) echo "             Please answer by typing [y]es or [n]o.";;
    esac
done

if [ "$CONF" == 1 ]; then
echo -e "             ${GREEN}>${NC} Starting ${VSCODE}..."
    echo "1. Put both VScode/Codium and terminal windows visible"
    if [ "$VSCODE" == 'vscodium' ]; then
        open "/Applications/VSCodium.app"
    else
        open "/Applications/Visual\ Studio\ Code.app"
    fi
    echo "2. Click the file icon at the top of the left tool bar."
    echo "3. Click then the 'Open Folder' button"
    echo "4. Navigate to the 'BIO410_Install' folder containing this script and validate"
    echo "5. Tick the 'Trust the authors of all files in the parent folder' box"
    echo "6. Validate with 'Yes, I trust the authors'"
    echo "7. Double-click the file 'my_first_script.py', created by this bash script"
    echo "8. In the small window proposing to install python extension at the right bottom"
    echo "9. Click the 'Install' button"
    echo "10. Finally, click the 'run' button (triangle) visible on the same line as the script name"
    echo -e "\n** ${GREEN}Congratulations, set up is complete${NC} **"
    echo -e "\nScreenshots are available at this address in the chapter"
    echo "Configuration de VSCode/Codium"
    echo -e "\nhttps://github.com/ThiGre38/BIO410Install/blob/main/README.md"
fi

echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"
exit 0
