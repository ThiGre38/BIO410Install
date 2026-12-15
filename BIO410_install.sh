#!/bin/bash
#: Title       : BIO410_Install
#: Date        : 2026-01-23
#: Updated     : 2026-06-03
#: Author      : Thierry Gautier <tgauti@free.fr>
#: Version     : 2.0
#: Description : Automatize a Macintosh for the BIO410 "Projet en biologie computationnelle" Practical.
#: Usage       : bash BIO410_Install.sh [options]
#: Options     : --remove, --help, --version

############# PARAMETERS SECTION ###############

# tell the script to exit immediately on any error rather than continuing to
# the next command after the command with the error
set -euo pipefail

# print each command being executed
# set -x

# ---- parameters ----
# Colors for status messages
VERSION=2.0
RED='\033[1;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

TARGET_DIR="${HOME}/Documents/BIO410"
#VSCODE='vscodium'
# To change for the release.
VSCODE='visual-studio-code'
REMOVE=false

# tell the script to exit when you press ctrl-c
trap "exit" INT

#---- some functions ----

function quiet() {
    # run a command without any output
    "$@" &>/dev/null
}

function exists() {
    # run the quiet command to test for presence
    quiet command -v "$@"
}

# Install VSCode
function install_app(){
   if test -d "$FILE_LOC";then
       true
   else
       echo -e "\n       ${CYAN}>>>>>>> Installation de $1...${NC}"
       brew install --cask $1
   fi
   echo -e "             ${GREEN}>${NC} $1 is installed."
   version=`code --version`
   version=`echo ${version} | cut -f1 -d" "`
   echo -e "             version: ${YELLOW}VS Code${version}${NC}"
}

function title_sup(){
echo -e "\n ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#              ${YELLOW}AUTOMATIC CONFIGURATION            ${BLUE}#${NC}"
echo -e " ${BLUE}#                ${YELLOW}of MacOS and Linux               ${BLUE}#${NC}"
echo -e " ${BLUE}#                    ${YELLOW}for BIO410                   ${BLUE}#${NC}"
echo -e " ${BLUE}#         ${GREEN}®2026 TG - UFR chimie biologie          ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}"
}
function title_inf(){
#echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}#${NC} This script will test your machine and install  ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - brew: a package manager                 ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - an IDE: VSCode from MicroSoft           ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}       - Python 3: a scientific coding langage   ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}Follow the instructions that will appear       ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC}  ${RED}on your screen...                              ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}
function title_usage() {
#echo -e " ${BLUE}###################################################${NC}"
echo -e " ${BLUE}# ${YELLOW}Usage${NC}: bash BIO410Install.sh [options]          ${BLUE}#${NC}"
echo -e " ${BLUE}# ${YELLOW}Options${NC}:                                        ${BLUE}#${NC}"
#echo -e " ${BLUE}#${NC} --codium       install VSCodium as IDE          ${BLUE}#${NC}"
#echo -e " ${BLUE}#${NC} --zed          install Zed as IDE               ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --check, -c        ${GREEN}check the installation       ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --remove, -r       ${RED}remove all Installations     ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --help, -h         show this message            ${BLUE}#${NC}"
echo -e " ${BLUE}#${NC} --version, -v      display version info         ${BLUE}#${NC}"
echo -e " ${BLUE}###################################################${NC}\n"
}

function detect_OS() {
    echo -e " ${MAGENTA} 1.>>>>>>>>>>>${NC} Detecting environment."
    # Initialise variables
    OS="$(uname -s)"
    isMacOS=false
    isLinux=false
    OSV="$(uname -o)"
    OSR="$(uname -r)"
    proc="$(uname -m)"
    case "$OS" in
        Darwin*) isMacOS=true;
            echo -e "             ${GREEN}>${NC} Script launched on MacOS";;
        Linux*) isLinux=true;
            echo -e "             ${GREEN}>${NC} Script launched on Linux";;
        *) echo -e " ${RED}Error${NC}: Unsupported OS $OS";
            echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}";
            exit 1;;
    esac
    echo -e "             Processor: ${YELLOW}${proc}${NC}"
    echo -e "             OS version: ${YELLOW}${OSV}${NC}, ${YELLOW}${OSR}${NC}"
}

function package_management() {
    if [[ $isMacOS || $isLinux ]]; then
       if ! exists brew; then
            echo -e "       ${CYAN}>>>>>>> Installation de brew${NC}"
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            if $isMacOS;then
                echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ${HOME}/.zhsrc
                eval "$(/opt/homebrew/bin/brew shellenv)"
            else
                test -d ~/.linuxbrew && eval "$(~/.linuxbrew/bin/brew shellenv)"
                test -d /home/linuxbrew/.linuxbrew && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
                echo "eval \"\$($(brew --prefix)/bin/brew shellenv)\"" >> ~/.bashrc
                source ~/.bashrc
            fi
            if ! exists brew; then
               echo -e "\n ${RED} >>>>>>>>>>> Brew installation failed${NC}"
               echo -e " ${RED} >>>>>>>>>>> Please check your set up and this script.${NC}"
               echo -e " ${YELLOW} >>>>>>>>>>> Contact a teacher for help <<<<<<<<<<<${NC}"
               exit 1
            fi
       else echo -e "             ${GREEN}>${NC} brew is installed."
            brew_version=`brew --version`
            echo -e "             version: ${YELLOW}${brew_version}${NC}"
       fi
    fi
}


function install_macos(){
    # Install python3 for MacOS
    if exists python3 || exists python; then
            echo -e "             ${GREEN}>${NC} Python is installed."
        else
            echo -e "       ${CYAN}>>>>>>> Installation de Python3"
            brew install python
            echo -e "             ${GREEN}>${NC} Python3 installed."
            ln -s /opt/homebrew/bin/python3 /opt/homebrew/bin/python > /dev/null 2>&1 ||true
    fi
    # Display python version
    if exists python3; then
        python_version=`python3 --version`
        echo -e "             version: ${YELLOW}${python_version}${NC}"
    fi
    #To change for release
    FILE_LOC="/Applications/Visual Studio Code.app"
    app="visual-studio-code"
    install_app ${app}
    #FILE_LOC="/Applications/VSCodium.app"
    #app="vscodium"
    #install_app ${app}
}

function install_linux(){
    # Install python3 for Linux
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
        echo -e "             version: ${YELLOW}${python_version}${NC}"
    fi
    app="code"

    if ! exists code;then
        echo -e "\n       ${CYAN}>>>>>>> Installation de ${app}...${NC}"
        sudo apt-get install code
    fi
        echo -e "             ${GREEN}>${NC} ${app} is installed."
    version=`code --version`
    version=`echo ${version} | cut -f1 -d" "`
    echo -e "             version: ${YELLOW}VS Code${version}${NC}"
}

function check_env(){
    echo "This script works on macOS and popular Debian/Ubuntu Linux distros."
    echo
    detect_OS
    echo -e "\n ${MAGENTA} 2.>>>>>>>>>>>${NC} Checking dependencies."
    echo -e "             ${GREEN}>${NC} brew:"

    # Test of the directory
    if exists brew; then
        brew_version=`brew --version`
        echo -e "                    ${GREEN}✔${NC} ${brew_version}${NC}"
        BADPIX=false
    else
        echo -e "                    ${RED}𐄂${NC} not yet installed."
        BADPIX=true
    fi
    echo -e "             ${GREEN}>${NC} python3:"
    if exists python3; then
        python_version=`python3 --version`
        echo -e "                    ${GREEN}✔${NC} ${python_version}"
        BADPYT=false
    else
        echo -e "                    ${RED}𐄂${NC} not yet installed."
        BADPYT=true
    fi

    echo -e "             ${GREEN}>${NC} VSCode:"
    if exists code;then
        version=`code --version`
        version=`echo ${version} | cut -f1 -d" "`
        echo -e "                    ${GREEN}✔${NC} ${version}${NC}"
        BADCOD=false
    else
        echo -e "                    ${RED}𐄂${NC} not yet installed."
        BADCOD=true
    fi
    echo
    if [[ "$BADPYT" == "false" && "$BADPIX" == "false" && "$BADCOD" == "false" ]];then
        echo -e " ${MAGENTA} 3.>>>>>>>>>>>${NC} Installation complete!"
        echo; exit 0
    else
        echo -e " ${MAGENTA} 3.>>>>>>>>>>>${NC} Installation incomplete!"
        echo -e " ${RED} ==>${NC} Check the procedure or ask the prof. ${RED}<==${NC}"
        echo; exit 1
    fi
}

# Suppression of the installed programs (brew/VSCode/python3)
function complete_remove(){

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
# Beginning of removal TODO: SECTION OF CODE TO REWRITE AS A FUNCTION
    if $SUPP;then
        echo -e "\n       ${GREEN}No changes were made.${NC}"
        echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"
        exit 0
    else
        echo -e "\n ${MAGENTA} >>>>>>>>>>>>${NC} ${RED} REMOVAL REQUESTED ${NC}"
        detect_OS
        if $isMacOS; then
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
        fi
        echo -e "\n       ${RED}>>>>>>> Removing VScode?${NC}"
        while true; do
	        read -p "       Ready to start? (yes/no) " yn
	        case $yn in
	            [Yy]* ) echo -e "             ${RED}>${NC} Ok, removing VSCode...";
	                    if test -d "/Applications/Visual Studio Code.app"; then
							#echo "REMOVING VSCode"
                            brew remove ${VSCODE} # brew remove visual-studio-code
                        else
                            echo -e "${RED}Error${NC}: VSCode was not found on this machine."
                        fi; break;;
	            [Nn]* ) echo -e "             ${RED}>${NC} Ok, leaving VSCode"; break;;
                    * ) echo "             Please answer by typing [y]es or [n]o.";;
            esac
        done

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

############# MAIN CODE SECTION #########
# check the option chosen by the user:
while [[ $# -gt 0 ]]; do
    case "$1" in
        #-C| --Codium) VSCODE='vscodium' ;;
        -r|--remove) title_sup; complete_remove ;;
        -h|--help) title_sup; title_usage; exit 0 ;;
        -v|--version) title_sup;
            echo -e "${BLUE} # ./BIO410_install.sh${NC}: version ${VERSION}               ${BLUE}#${NC}";
            echo -e " ${BLUE}###################################################${NC}\n";
            exit 0;;
        -c|--check) title_sup; check_env;;
        *) echo "Option non reconnue: $1" >&2; title_usage; exit 1 ;;
    esac
    shift
done
# if no option, then start main activity
title_sup
title_inf
detect_OS
# Testing the environnement (MacOS or Linux)
# TODO : Windows
# set up package management
echo -e "\n ${MAGENTA} 2.>>>>>>>>>>>${NC} Set up package management."
package_management

# If on MacOS or Linux, then install app according to user selection
if $isMacOS; then
    install_macos
elif $isLinux; then
    install_linux
else
    echo -e "${RED}Global error{$NC}: wrong OS"
    exit 1
fi

# Machine is correctly set up
echo -e "\n       ${CYAN}>>>>>>> Your machine is set up.${NC}"

# Testing python with a basic script
echo -e "\n ${MAGENTA} 3.>>>>>>>>>>>${NC} Testing the new set up."
echo -e "       ${CYAN}>>>>>>> Creating a basic python script:${NC}\n"

# creating the python script
mkdir -p $TARGET_DIR
cd $TARGET_DIR
cat << 'EOF' > my_first_script.py
#!/usr/bin/env python3
print("Hello world!")
EOF

# Displaying the script
cat my_first_script.py

# Executing the script
echo -e "\n       ${CYAN}>>>>>>> Executing the script:${NC}"
if exists python3; then
    echo -e "${BLUE}Command issued:${NC} python3 my_first_script.py"
    echo -e "${BLUE}Result:${NC}"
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
# VSCode configuration
echo -e "\n ${MAGENTA} 5.>>>>>>>>>>>${NC} VSCode configuration."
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
    echo "1. Put both VScode and terminal windows visible"
    if $isMacOS;then
        # open "/Applications/VSCodium.app"
        open "/Applications/Visual Studio Code.app"
    fi
    echo "2. Click the file icon at the top of the left tool bar."
    echo "3. Click then the 'Open Folder' button"
    echo "4. Navigate to the 'BIO410' folder containing this script and validate"
    echo "5. Tick the 'Trust the authors of all files in the parent folder' box"
    echo "6. Validate with 'Yes, I trust the authors'"
    echo "7. Click the file 'my_first_script.py', created by this bash script"
    echo "8. In the small window proposing to install python extension at the right bottom,click the 'Install' button"
    echo "9. Finally, click the 'run' button (triangle) visible on the same line as the script name (Top rightof the window)."
    echo -e "\n** ${GREEN}Congratulations, set up is complete${NC} **"
    echo -e "\nScreenshots are available at this address in the chapter"
    echo "Configuration de VSCode/Codium"
    echo -e "\nhttps://github.com/ThiGre38/BIO410_Install/README.md"
fi

echo -e "\n       ${CYAN}>>>>>>> End of Script.${NC}\n"
exit 0
