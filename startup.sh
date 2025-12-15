#!/bin/bash

# Colors
PRP="\033[1;35m"	# Purple color
BWN="\033[0;33m"	# Brown color
GRN="\033[0;32m"	# Green color
RED='\033[0;31m'	# Red color
NC='\033[0m'		# No color
TXT=$NC
SUBTXT=$NC
HEADLINE=$PRP

# Text Makros
ABORTION_TXT="${RED}---===xxx===---\nAborted startup script${NC}"
INVALID_SYNTAX_ERR="${RED}    Invalid Syntax, only alphanumeric characters or '_'${NC}"
EXIT=exit

# Default Values for .env
DEFAULT_VOL_PATH=/home/user/inception
DEFAULT_ROOT_MAIL=dummy@mail.com
DEFAULT_USER_NAME=user42
DEFAULT_USER_MAIL=dummy2@mail.com

# Default Value to use for /etc/hosts
HOST_URL=sikunne.42.fr

# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Starting the Script                           				              |
# /////////////////////////////////////////////////////////////////////////////

# Make runtime scripts for each service executable
chmod +x ./srcs/requirements/bonus/html/tools/run.sh
chmod +x ./srcs/requirements/mariadb/tools/run.sh
chmod +x ./srcs/requirements/wordpress/tools/run.sh
chmod +x ./install_pre.sh

# Start Message
echo -e     "${TXT}Welcome to the startup script"
echo -e     "This will guide you through installing and configuring my Inception Project"
echo -e     "First, we need to create some Configurations"
echo -e     "Input: Unless otherwise specified, you may only use a-z, A-Z, 0-9, and _"
echo -e     "${RED}To cancel this at any point, type "exit" and press Enter to abort${NC}"


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# VOLUME_DIR      volume_dir    DEFAULT_VOL_PATH				              |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: Volume directory ${GRN}#${RED}.......................${NC}"
echo -e     "This project will be creating some websites,"
echo -e     "which can be accessed on your local machine.${NC}"
echo -e "${TXT}Please specify, where to create the directory for this:${NC}"
    echo -e "${SUBTXT}    Write an absolute path, NOT ending in /${NC}"
    echo -e "${SUBTXT}    For this input, there is a different Syntax then usual:${NC}"
    echo -e "${SUBTXT}        Special characters like quotes, or \$ have to be escaped."
    echo -e "${SUBTXT}        Example: To get \"quoted\" write out \\\"quoted\\\" (with the \")."
    echo -e "${RED}        You may NOT use spaces, even when they are escaped!"
    echo -e "${SUBTXT}    Or just press Enter for default (${DEFAULT_VOL_PATH})"
    echo -e "${SUBTXT}    Examples: /home/user/data, /var, /usr/src, exit${NC}"
    echo -n "    User input >"
    read volume_dir
    # Default check
    if [ -z "$volume_dir" ] ; then
        echo -e "${SUBTXT}    No input given, using default${NC}"
        volume_dir=${DEFAULT_VOL_PATH}
    fi
    # Abortion
    if [ "$volume_dir" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# SSL Certificates      ssl_phrase					                          |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: Ssl Certificates ${GRN}######${RED}..................${NC}"
echo -e "${TXT}In order to use https, we need to create an ssl certificate${NC}"
echo -e "${TXT}Please enter a secret and unique passphrase for this${NC}"
echo -e "${SUBTXT}    Examples: super_secret_phrase321, pwd123, My_Secret_ssl_your_name_here, exit${NC}"
while [ true ]
do
    echo -n "    User input >"
    read ssl_phrase
    # Default check
    if [ -z "$ssl_phrase" ] ; then
        echo -e "${RED}Passphrase may not be empty!${NC}"
        continue
    fi
    ssl_phrase=$(echo "$ssl_phrase" | tr "=" " ")
    export "$ssl_phrase" 2>/dev/null
    if [ $? -eq 1 ] ; then
        echo -e "${INVALID_SYNTAX_ERR}"
        continue
    fi
    # Abortion
    if [ "$ssl_phrase" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break
done


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Root Password      E_MDB_ROOT_PWD    root_pwd			      	              |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: Root Password    ${GRN}#########${RED}...............${NC}"
echo -e "${TXT}For the MariaDB and root we will need an administrator account.${NC}"
echo -e "${TXT}The username will be 'root', but you need to specify a password${NC}"
echo -e "${SUBTXT}    Examples: SeCrEt_RoOt_PaSwOrD-123, xX_edgy_password-darklord_Xx, exit${NC}"
while [ true ]
do
    echo -n "    User input >"
    read root_pwd
    # Default check
    if [ -z "$root_pwd" ] ; then
        echo -e "${RED}Password may not be empty!${NC}"
        continue
    fi
    root_pwd=$(echo "$root_pwd" | tr "=" " ")
    export "$root_pwd" 2>/dev/null
    if [ $? -eq 1 ] ; then
        echo -e "$INVALID_SYNTAX_ERR"
        continue
    fi
    # Abortion
    if [ "$root_pwd" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break
done


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Root User Mail Adress      E_WP_ROOT_MAIL    root_mail    DEFAULT_ROOT_MAIL |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: Root E-Mail      ${GRN}############${RED}............${NC}"
echo -e "${TXT}The root account needs an email adress.${NC}"
echo -e "${TXT}This is never really used, but is in theory needed for password recovery and such${NC}"
echo -e "${SUBTXT}    For this input, there is a different Syntax then usual:${NC}"
echo -e "${SUBTXT}        Use the typical Email naming pattern${NC}"
echo -e "${SUBTXT}    Or just press Enter for default (${DEFAULT_ROOT_MAIL})"
echo -e "${SUBTXT}    Examples: max-muster@gmail.com, szfwcaadvdcwfuwnei@nesopf.com, exit${NC}"
while [ true ]
    do
    echo -n "    User input >"
    read root_mail
    # Default check
    if [ -z "$root_mail" ] ; then
        echo -e "${SUBTXT}    No input given, using default${NC}"
        root_mail=${DEFAULT_ROOT_MAIL}
    fi
    # Abortion
    if [ "$root_mail" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break 
done

# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# User Name      E_MDB_USER    user_name    DEFAULT_USER_NAME                 |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: Username         ${GRN}###############${RED}.........${NC}"
echo -e "${TXT}Now we need to create an actual User${NC}"
echo -e "${TXT}This User will have full control of our MariaDb, and regular Access in our Wordpress${NC}"
echo -e "${TXT}Please enter a Username for them${NC}"
echo -e "${SUBTXT}    Only use a-z, A-Z, 0-9, and any of .,;:!?-+_${NC}"
echo -e "${SUBTXT}    Or just press Enter for default (${DEFAULT_USER_NAME})"
echo -e "${SUBTXT}    Examples: user1234, sikunne, likunne, exit${NC}"
while [ true]
    do 
    echo -n "    User input >"
    read user_name
    # Default check
    if [ -z $user_name ] ; then
        echo -e "${SUBTXT}    No input given, using default${NC}"
        user_name=${DEFAULT_USER_NAME}
    fi
    user_name=$(echo "$user_name" | tr "=" " ")
    export "$user_name" 2>/dev/null
    if [ $? -eq 1 ] ; then
        echo -e "$INVALID_SYNTAX_ERR"
        continue
    fi
    # Abortion
    if [ $user_name = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break
done


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# User Password      E_MDB_USER_PWD    user_pwd                               |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: User Password    ${GRN}##################${RED}......${NC}"
echo -e "${TXT}Please create a password for $user_name${NC}"
echo -e "${SUBTXT}    Only use a-z, A-Z, 0-9, and any of .,;:!?-+_${NC}"
echo -e "${SUBTXT}    Examples: SeCrEt_UsEr_PaSwOrD-123, xX_edgy_password-darklord_Xx, exit${NC}"
while [ true ]
    do
    echo -n "    User input >"
    read user_pwd
    # Default check
    if [ -z "$user_pwd" ] ; then
        echo -e "${RED}Password may not be empty!${NC}"
    fi
    user_pwd=$(echo "$user_pwd" | tr "=" " ")
    export "$user_pwd" 2>/dev/null
    if [ $? -eq 1 ] ; then
        echo -e "$INVALID_SYNTAX_ERR"
        continue
    fi
    # Abortion
    if [ "$user_pwd" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break
done


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# User Mail Adress      E_WP_MAIL    user_mail    DEFAULT_USER_MAIL           |
# /////////////////////////////////////////////////////////////////////////////
echo -e "\n\n${HEADLINE}Configuring: User E-Mail      ${GRN}#####################${RED}...${NC}"
echo -e "${TXT}This user needs an email adress.${NC}"
echo -e "${TXT}This is never really used, but is in theory needed for password recovery and such${NC}"
echo -e "${SUBTXT}    For this input, there is a different Syntax then usual:${NC}"
echo -e "${SUBTXT}        Use the typical Email naming pattern${NC}"
echo -e "${RED}    May NOT be ${root_mail}, as that is roots mail${NC}"
echo -e "${SUBTXT}    Or just press Enter for default (${DEFAULT_USER_MAIL})"
echo -e "${SUBTXT}    Examples: max-muster@gmail.com, szfwcaadvdcwfuwnei@nesopf.com, exit${NC}"
while [ true ]
    do
    echo -n "    User input >"
    read user_mail
    # Default check
    if [ -z "$user_mail" ] ; then
        echo -e "${SUBTXT}    No input given, using default${NC}"
        user_mail=${DEFAULT_USER_MAIL}
    fi
    # Abortion
    if [ "$user_mail" = $EXIT ] ; then
        echo -e "${ABORTION_TXT}"
        exit
    fi
    break
done


# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Use the data and create config files / change paths                         |
# /////////////////////////////////////////////////////////////////////////////

# Adjust Makefile path
sed -i -e "14s#.*#VOLUME_DIR          = $volume_dir#" Makefile

# Create ssl certificates
rm -f ./secrets/server.key ./secrets/server.crt
openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj "/CN=$ssl_phrase" -keyout ./secrets/server.key -out ./secrets/server.crt

# Create .env
rm -f ./secrets/.env
touch ./secrets/.env
echo "# The folder, where your Docker Volumes will be mounted"      >> ./secrets/.env
echo "VOLUME_DIR=$volume_dir"                                       >> ./secrets/.env
echo ""                                                             >> ./secrets/.env
echo "# Name of the Database Wordpress uses"                        >> ./secrets/.env
echo "E_MDB_DBNAME=inceptionDB"                                     >> ./secrets/.env
echo "# Port to connect Wordpress and MariaDB"                      >> ./secrets/.env
echo "E_MDB_PORT=3306"                                              >> ./secrets/.env
echo ""                                                             >> ./secrets/.env
echo "# Password for root user of MariaDB and Admin of Wordpress "  >> ./secrets/.env
echo "E_MDB_ROOT_PWD=$root_pwd"                                     >> ./secrets/.env
echo "# Mail for the Root user (can be dummy@mail.com)"             >> ./secrets/.env
echo "E_WP_ROOT_MAIL=$root_mail"                                    >> ./secrets/.env
echo ""                                                             >> ./secrets/.env
echo "# Username of someone wil full control over MariaDB, "        >> ./secrets/.env
echo "#  and a normal user in Wordpress"                            >> ./secrets/.env
echo "E_MDB_USER=$user_name"                                        >> ./secrets/.env
echo "# Password for said User"                                     >> ./secrets/.env
echo "E_MDB_USER_PWD=$user_pwd"                                     >> ./secrets/.env
echo "# Mail Adress for that user (can be dummy2@mail.com)"          >> ./secrets/.env
echo "E_WP_MAIL=$user_mail"                                         >> ./secrets/.env

# Add into hosts, in case we dont already have it
cat /etc/hosts | grep 127.0.0.1 | grep -q $HOST_URL
if [ $? -eq 1 ] ; then
    echo "127.0.0.1   $HOST_URL   www.$HOST_URL # Inception by Lilly81324" >> /etc/hosts
fi

# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Final Output Message                                                        |
# /////////////////////////////////////////////////////////////////////////////

echo -e "\n\n${HEADLINE}Configuration finished!        ${GRN}########################${NC}"
echo -e "${TXT}The startup script has finished, and created:"
echo "    a .env file"
echo "    a server.key"
echo "    a server.crt"
echo "    and added $HOST_URL to the hosts"
echo "To view the given data, look at $PWD/secrets/.env ."
echo "The startup file has also changed the path in the Makefile."
echo "You may now use the Makefile."
echo "Type 'make help' for more instructions."
echo -e "To start the project, run 'make' and when it finishes, 'make run'.${NC}"