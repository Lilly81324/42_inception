FROM debian:bookworm-20251117-slim

WORKDIR /var/www/html/sikunne.42.fr

COPY . .

RUN apt update

# Install packages needed
# Wordpress -> obvious
# php-fpm -> Php Execution CGI
# wget -> For Downloading from Website
# gettext-base -> For envsubst
# curl -> For installing wp client
RUN apt install -y wordpress php-fpm wget gettext-base curl

# Download Wordpress into html folder
RUN wget https://wordpress.org/latest.tar.gz
RUN tar -xvzf latest.tar.gz
RUN rm latest.tar.gz

# Make Wordpress and nginx users owner of html dir
RUN chown -R www-data:www-data /var/www/html

# Set our new Config, so Wordpress listens on 9000 to any Connection
RUN rm -f /etc/php/8.2/fpm/pool.d/www.conf
RUN cp ./conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Remove old config, so we can specify the Database to service
RUN rm -f ./wordpress/wp-config.php

# Install wp-cli for interactin with wordpress via terminal
RUN mkdir wp-cli
RUN cd wp-cli
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar 
RUN mv wp-cli.phar /usr/local/bin/wp
RUN wp core download --allow-root
RUN cd ..
RUN rm -rf wp-cli

# Run in foreground
CMD ["./tools/run.sh"]