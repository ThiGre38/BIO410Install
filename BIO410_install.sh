#!/bin/bash

# tell the script to exit immediately on any error rather than continuing to
# the next command after the command with the error
set -e

# print each command being executed
# set -x

# TO CHECK AND USE
# set -euo pipefail

# Colors for status messages
RED='\033[0;31m'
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

function quiet() {
    # run a command without any output
    "$@" &>/dev/null
}

function exists() {
    # run the quiet command to test for presence
    quiet command -v "$@"
}
title_sup(){
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#              ${YELLOW}AUTOMATIC CONFIGURATION            ${BLUE}#${NC}"
echo -e " ${BLUE}#                ${YELLOW}of MacOS and Linux               ${BLUE}#${NC}"
echo -e " ${BLUE}#                    ${YELLOW}for BIO410                   ${BLUE}#${NC}"
echo -e " ${BLUE}#         ${GREEN}®2026 TG - UFR chimie biologie          ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}"
}
title_inf(){
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#${NC} This script will test your machine and install  ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - brew: a package manager                 ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - VSCode: an IDE from Microsoft corp.     ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - Python 3: a scientific coding langage   ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}Follow the instructions that will appear       ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}on your screen...                              ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}
title_usage() {
echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#${NC} Usage: bash BIO410Install.sh [options]          ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} Options:                                        ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --codium    install VSCodium instead of VSCode  ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --remove    remove all Installation             ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --help, -h    Show this                         ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}


while [[ $# -gt 0 ]]; do
    case "$1" in
        --codium) VSCODE='vscodium' ;;
        --remove) REMOVE=true ;;
        -h|--help) title_sup; title_usage; exit 0 ;;
        *) echo "Option non reconnue: $1" >&2; title_usage; exit 1 ;;
    esac
    shift
done


title_sup
title_inf
#exit 0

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
     echo -e "\n           ${YELLOW} This environment is not yet supported.${NC}"
     exit 0
else echo -e "\n             ${RED}> ERROR: Insupported environment."
     echo -e "\n ${RED} >>>>>>>>>>> This script works only on MacOS and Linux.${NC}"
     echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
     echo -e "  ${RED}          ************ BYE ****************${NC}\n"; exit 1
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

# set up vscode/vscodium for MacOS
if $isMacOS; then
    FILE_LOC1="/Applications/Visual Studio Code.app"
    FILE_LOC2="/Applications/VSCodium.app"
    # Checks for presence of VSCode.app or VSCodium.app
    if test -d "$FILE_LOC1" && ${VSCODE}="visual-studio-code"; then
        echo -e "\n             ${GREEN}>${NC} VSCode is installed."
    elif test -d "$FILE_LOC2" && ${VSCODE}="vscodium"; then
        echo -e "\n             ${GREEN}>${NC} VSCodium is installed."
    fi

    # Checks for user choice and install accordingly
    if VSCODE="visual-studio-code"; then
        echo -e "\n       ${CYAN}>>>>>>> Installation de VSCode${NC}"
        brew install --cask ${VSCODE}
        if test -d "$FILE_LOC1"; then
           echo -e "\n             ${GREEN}>${NC} VSCode installed."
        else
           echo -e "\n ${RED} >>>>>>>>>>> VSCode installation failed${NC}"
           echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
           echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
           exit 1
        fi
    fi

    if VSCODE="vscodium"; then
        echo -e "\n       ${CYAN}>>>>>>> Installation de VSCodium${NC}"
        brew install --cask ${VSCODE}
        if test -d "$FILE_LOC2"; then
           echo -e "\n             ${GREEN}>${NC} VSCodium installed."
        else
           echo -e "\n ${RED} >>>>>>>>>>> VSCodium installation failed${NC}"
           echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
           echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
           exit 1
        fi
    fi
fi

# set up python3 for MacOS
if exists python3; then
        echo -e "             ${GREEN}>${NC} Python already installed, skipped."
    else
        echo -e "       ${CYAN}>>>>>>> Installation de Python 3"
        #brew install python
        echo -e "             ${GREEN}>${NC} Python installed."
fi
if exists python3; then
    python_version=`python3 --version`
    echo -e "             version: ${python_version}"
fi

echo -e "\n       ${CYAN}>>>>>>> Your machine is set up.${NC}"

echo -e "\n ${MAGENTA} 3.>>>>>>>>>>>${NC} Testing the new set up."
echo -e "       ${CYAN}>>>>>>> Creating a basic python script:${NC}\n"


cat << 'EOF' > my_first_script.py
#!/usr/bin/env python3
print("Hello world!")
EOF

cat my_first_script.py

echo -e "\n       ${CYAN}>>>>>>> Executing the script:${NC}"
if exists python3; then
    python3 my_first_script.py

    echo -e "\n ${MAGENTA} 4.>>>>>>>>>>>${NC} Python3 is working\n."
else
    echo -e "\n ${RED} >>>>>>>>>>> Python3 installation failed${NC}"
    echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
    echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
    exit 1
fi

echo -e "       ${CYAN}>>>>>>> End of Installations.${NC}\n"

echo -e "\n ${MAGENTA} 5.>>>>>>>>>>>${NC} VSCode/Codium configuration."
echo -e "\n       ${CYAN}>>>>>>> Souhaitez-vous effectuer la configuration ?${NC}"






