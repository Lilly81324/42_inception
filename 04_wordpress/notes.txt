This is basically taken 1:1 from:
https://www.ionos.de/digitalguide/hosting/blogs/wordpress-nginx/

Installing:
apt install wordpress

Install PHP:
sudo apt install php-fpm

Install wget:
sudo apt install wget

Make directory for html pages:
(I recommend replacing example.com with something unique to you)
sudo mkdir -p /var/www/html/example.com
cd /var/www/html/example.com

In that folder, download and unzip wordpress:
wget https://wordpress.org/latest.tar.gz
tar -xvzf latest.tar.gz

Wordpress Config --------------------------------------------------------------

You need to set up a Config for Wordpress, 
so it knows how to access the mariaDB Database.
For this, I just took the automatically generated config,
and put in my Databases information:
define( 'DB_NAME', 'inceptionDB' );
define( 'DB_USER', 'user' );
define( 'DB_PASSWORD', '***' );
define( 'DB_HOST', 'mariadb:3306' );

Fix your old config. ------------------------------------
Whoops, we now need an entirely different config for our server.
So look into what we did so far and into the local file called:
new_server.conf

You can skip this step, by just copying and adjusting that file.
But if you want to learn about what why we do things, 
keep reading this block.

Our Server has to be listening through Tls, meaning Https.
So we still keep our ssl stuff the same.
The nginx is supposed to be reachable through 443, 
so thats what it will isten on.
We set it, so if we access a directory, 
it first looks for the index php file, then the html files and so on.
We enable a limit on how big a Requests body can be, 
to stop overloading our server.
We keep our / root Location to act as the homepage.
We say in which order it should try to look for a specified file,
with try_files.
We add a Location for the favicon.ico, because browsers always ask for it,
and now they stop complaining that we dont have one.
Similar thing for /robots, this is for Search Engines,
and our logs would be filled with errors and complaints,
if we didnt have this dummy Location.
Now this is where we actually do the important stuff.
The last Location (location ~ \.php$) specifies,
that for any .php file we try to access, 
the Request is redirected to the Phps CGI socket.
(unix:/var/run/php/php8.2-fpm.sock)
This allows Php to interact with WordPress and our Requests.


Important things in the configs:

wp-config.php (found in the root of wordpress)
define( 'DB_NAME', 'inceptionDB' ); 	-> Name of our Database
define( 'DB_USER', 'user' );			-> Name of our Database User
define( 'DB_PASSWORD', 'password' );	-> Pasword of that User
define( 'DB_HOST', 'mariadb' );			-> Name of the Database Container

www.conf (found in /etc/php/8.2/fpm/pool.d/)
listen = 0.0.0.0:9000					-> Listen to all IPs, connecting through 9000

