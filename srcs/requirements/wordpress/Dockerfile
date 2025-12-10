FROM debian:bookworm-20251117-slim

WORKDIR /var/www/html/wp_data

COPY . .

RUN apt update

# Install packages needed
# Wordpress -> obvious
# php-fpm -> Php Execution CGI
# wget -> For Downloading from Website
# gettext-base -> For envsubst
# curl -> For installing wp client
# netcat-traditional -> For netcat, waiting on mDB
RUN apt install -y wordpress php-fpm wget gettext-base curl netcat-traditional

# Make Wordpress and nginx users owner of html dir
# RUN chown -R www-data:www-data /var/www/html

# Set our new Config, so Wordpress listens on 9000 to any Connection
RUN rm -f /etc/php/8.2/fpm/pool.d/www.conf
RUN cp ./conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Install wp-cli for interacting with Wordpress through Terminal
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar 
RUN mv wp-cli.phar /usr/local/bin/wp

# Run in foreground
CMD ["./tools/run.sh"]