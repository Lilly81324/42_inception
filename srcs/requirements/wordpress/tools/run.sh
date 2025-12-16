#!/bin/bash

cd /var/www/html/sikunne.42.fr

# Download Wordpress into html folder
if [ $(ls ./wordpress | wc -l) -eq 0 ]
then
    echo "Empty Volume, downloading Wordpress"
    wget https://wordpress.org/latest.tar.gz
    tar -xvzf latest.tar.gz 1>/dev/null
    rm latest.tar.gz
else
    echo "Wordpress files already exist in Volume"
fi


# Substitute Enviroment Variables at runtime for security
# Need to declare, which to replace, 
# cause we dont want to replace $table_prefix
rm -f ./wordpress/wp-config.php
envsubst '$MDB_DATABASE $MDB_USER $MDB_PASSWORD $MDB_NAME $MDB_PORT' \
         < /var/www/html/wp_data/tools/template.php > ./wordpress/wp-config.php

cd /var/www/html/sikunne.42.fr/wordpress

# Depends on MariaDB, so wait plz
until nc -z mariadb 3306; do
    echo "Waiting for MariaDB..."
    sleep 1
done

# Configure Wordpress Basics
if ! wp core is-installed --allow-root ; then
    echo "Configuring Wordpress..."

    # Finish Quickinstall
    wp core install --url=sikunne.42.fr/ --title=Inception --admin_user=$WP_ROOT_USER --admin_password=$WP_ROOT_PASSWORD --admin_email=$WP_ROOT_EMAIL --allow-root
    
    # Make Normal User
    wp user create $WP_USER $WP_MAIL --role=author --user_pass=$WP_PASSWORD --allow-root

    # Create Lizard Page
    PAGE1_INDEX=$(wp post create /var/www/html/wp_data/tools/lizard_page.html \
        --post_type=post \
        --post_status=publish \
        --post_title="Lizard Page" \
        --allow-root \
        --porcelain)

    # Upload Image
    IMG_ID=$(wp media import /var/www/html/wp_data/tools/homepage_lizard.jpg \
        --porcelain \
        --allow-root)
    
    # Get path of Image
    IMG_PATH=$(wp post get $IMG_ID \
        --field=guid \
        --allow-root)

    # Make Template reference Image and Page
    sed -i -e "s#REPLACE_ME_WITH_THE_IMG_ID#$IMG_ID#" /var/www/html/wp_data/tools/homepage.html
    sed -i -e "s#REPLACE_ME_WITH_THE_IMG_PATH#$IMG_PATH#" /var/www/html/wp_data/tools/homepage.html
    sed -i -e "s#REPLACE_ME_WITH_THE_PAGE1INDEX#$PAGE1_INDEX#" /var/www/html/wp_data/tools/homepage.html
   
    HOME_INDEX=$(wp post create /var/www/html/wp_data/tools/homepage.html \
        --post_type=page \
        --post_status=publish \
        --post_title=Inception \
        --allow-root \
        --porcelain)

    # Set created Page as Homepage
    wp option update show_on_front page --allow-root
    wp option update page_on_front $HOME_INDEX --allow-root
else
    echo "Wordpress already configured"
fi


# Give full control to this command
exec php-fpm8.2 -F