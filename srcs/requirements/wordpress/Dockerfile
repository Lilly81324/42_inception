FROM debian:bookworm-20251117-slim

WORKDIR /var/www/html/sikunne.42.fr

RUN apt update

# Install packages needed
RUN apt install -y wordpress php-fpm wget

# Download Wordpress into html folder
RUN wget https://wordpress.org/latest.tar.gz
RUN tar -xvzf latest.tar.gz

# Make Wordpress and nginx users owner of html dir
RUN chown -R www-data:www-data /var/www/html

# Set our new Config, so Wordpress listens on 9000 to any Connection
RUN rm -f /etc/php/8.2/fpm/pool.d/www.conf
COPY ./www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Use our Config, so we can specify the Database to service
RUN rm -f ./wordpress/wp-config.php
COPY ./wp-config.php ./wordpress/wp-config.php

COPY ./run.sh ./run.sh

# Run in foreground
CMD ["php-fpm8.2", "-F"]