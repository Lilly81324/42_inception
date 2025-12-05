#!/bin/bash

# Substitute Enviroment Variables at runtime for security
# Need to declare, which to replace, 
# cause we dont want to replace $table_prefix
envsubst '$MDB_DATABASE $MDB_USER $MDB_PASSWORD $MDB_NAME $MDB_PORT' < ./tools/template.php > ./wordpress/wp-config.php

# Install wordpress client tool
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar 
mv wp-cli.phar /usr/local/bin/wp
wp core download --allow-root

cd /var/www/html/sikunne.42.fr/wordpress

# Finish Quickinstall
wp core install --url=sikunne.42.fr/ --title=Inception --admin_user=$WP_ROOT_USER --admin_password=$WP_ROOT_PASSWORD --admin_email=$WP_ROOT_EMAIL --allow-root
# Make Normal User
wp user create $MDB_USER simkue32@web.de --role=author --user_pass=$MDB_PASSWORD --allow-root

# Create Page

PAGE1_INDEX=$(wp post list --post_type=post --name="lizard_page" --field=ID --allow-root)
if [ -z "$PAGE1_INDEX" ] ; then
    echo "Creating Lizards in Wordpress Volume"
    # Create Post
    PAGE1_INDEX=$(wp post create /var/www/html/sikunne.42.fr/tools/lizard_page.html \
    --post_type=post \
    --post_status=publish \
    --post_title="Lizard Page" \
    --allow-root \
    --porcelain)
else
    echo "There are enough Lizards in the Wordpress Volume"
fi


# Set up Homepage, if it doesnt exist
HOME_INDEX=$(wp post list --post_type=page --name="inception" --field=ID --allow-root)
if [ -z "$HOME_INDEX" ] ; then
    echo "Creating Homepage in Wordpress Volume"
    # Upload Image
    IMG_ID=$(wp media import /var/www/html/sikunne.42.fr/tools/homepage_lizard.jpg \
    --porcelain \
    --allow-root)
    # Get path of Image
    IMG_PATH=$(wp post get $IMG_ID \
    --field=guid \
    --allow-root)
    # Make Page reference Image
    sed -i -e "s/REPLACE_ME_WITH_THE_IMG_ID/$IMG_ID/" /var/www/html/sikunne.42.fr/tools/homepage.html
    sed -i -e "s#REPLACE_ME_WITH_THE_IMG_PATH#$IMG_PATH#" /var/www/html/sikunne.42.fr/tools/homepage.html
    # Make Page reference Lizard Page
    sed -i -e "s/REPLACE_ME_WITH_THE_PAGE1INDEX/$PAGE1_INDEX/" /var/www/html/sikunne.42.fr/tools/homepage.html
    # Create Homepage
    HOME_INDEX=$(wp post create /var/www/html/sikunne.42.fr/tools/homepage.html \
    --post_type=page \
    --post_status=publish \
    --post_title=Inception \
    --allow-root \
    --porcelain)
    # Set created Page as Homepage
    wp option update page_on_front $HOME_INDEX --allow-root
else
    echo "Homepage already exists in Wordpress Volume"
fi


# Run in foreground
php-fpm8.2 -F