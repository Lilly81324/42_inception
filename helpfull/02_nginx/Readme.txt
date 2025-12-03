INSTALLING NGINX --------------------------------------------------------------

Install prerequisites:
sudo apt-get update
sudo apt install curl gnupg2 ca-certificates lsb-release debian-archive-keyring
Installs the packages for nginx

Fetch a signing key:
curl https://nginx.org/keys/nginx_signing.key | gpg --dearmor \
    | sudo tee /usr/share/keyrings/nginx-archive-keyring.gpg >/dev/null
Get signing keys from official website, convert it somehow,
then write it to /usr/share/keyrings/nginx-archive-keyring.gpg

(Optional:
Check for the fingerprint
Run:
gpg --dry-run --quiet --no-keyring --import --import-options import-show /usr/share/keyrings/nginx-archive-keyring.gpg
The result should contain the fingerprint
573BFD6B3D8FBC641079A6ABABF5BD827BD9BF62
)

Add nginx packages to apt installer:
echo "deb [signed-by=/usr/share/keyrings/nginx-archive-keyring.gpg] \
	http://nginx.org/packages/debian `lsb_release -cs` nginx" \
    | sudo tee /etc/apt/sources.list.d/nginx.list
Adds the keyring to the nginx files to the list of packages
(/etc/apt/sources.list.d/nginx.list)

Install nginx with:
sudo apt update
sudo apt install nginx

CONFIGURING NGINX -----------------------------------------------------------------

Recommended Links:
https://nginx.org/en/docs/http/ngx_http_core_module.html#location
(Documentation of the Location Block in Configs)
https://nginx.org/en/docs/http/ngx_http_core_module.html#directives
(Documentation of the Config Directives)

The main configuration file for nginx is /etc/nginx/nginx.conf
An example is found in one of the local files here,
called "original_config.conf"
It will usually include the server information in another file,
as specified in the configuration file.
(There will be a line like: "include /etc/nginx/conf.d/*.conf;")
For the default config file, 
it will run all files in the specified directory, ending in .conf.
By default, there will only be one file, "/etc/nginx/conf.d/default.conf".
A copy of this file is here, locally, called "original_server.conf".

I recommend keeping the /etc/nginx/nginx.conf as it is.
Instead, change the files in the /etc/nginx/conf.d directory,
to specify which servers you want to run.
So either delete all files, and then add your own configs, 
or change the existing ones.

In your config you can specify different Servers.
Theese are independent Locations that dont iteract with each other.
So for now, create one Server, by writing this into your config:
"server { }"
(without the quotation marks)
This represents one Server Block.

Our Server needs some information specified, 
which will be done inside the brackets.
Make sure to include spaces or newlines between different tokens.
(Dont write "server{location{}}", but "server { location { } }")

Start with specyfing, 
what Ip adress and port this server will be listening on like this:
listen       <ip>:<port>;
<ip>: IP adress to use for your server
<port>: port number the server will be listening on
To something like
listen 127.0.0.1:443

Now you can add Locations.
Theese are like directories in your server,
which can have special behaviour and dont have to match your local directory structure.
Theese are formatted just like the server, 
except you write them inside the Server brackets,
based on the server they belong to.
Specify each Location by giving it a name like this:
location /<name> { }
<name>: name of the Location, 
basically what you put in the search bar to reach this location.
(For more information on the name, look at:
https://nginx.org/en/docs/http/ngx_http_core_module.html#location)

Now inside each Location, we should define,
which folder on our local machine will provide the files for it.
We do this by writing this into our locations brackets:
root <path>
<path>: Directory on your local machine to match to this Location
(For example: "location /home { root /home/user/http }")
Keep in mind, that the Locations name will be appended at the end of root.
(When we access location /abc
with root /123
it looks for /123/abc)

Add as many Locations as you need, and as many Servers as you need.

Take a look at minimal.conf for some inspiration for some inspiration.
Design your server like this, 
and place it and all other servers you want into /etc/nginx/conf.d/

The subject calls for our Nginx running with TLSv1.2 or 1.3.
As Root / sudo go to your nginx folder (/etc/nginx/)
Make a directory for your ssl key and certificate here with
mkdir /etc/nginx/ssl

Create a Certificate and Key by running:
openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj "/CN=<your_intra>.42.fr" -keyout /etc/nginx/ssl/server.key -out /etc/nginx/ssl/server.crt
<your_intra>: Put your intra name here as a seed to create a unique certificate and key

Now mark your Nginx as using TLSv1.2 and TLSv1.3.
For this, inside your configs server {} block, add:
ssl_protocols TLSv1.3 TLSv1.2;
ssl_certificate /etc/nginx/ssl/server.crt;
ssl_certificate_key /etc/nginx/ssl/server.key;

As well as writing "ssl" after the value of your "listen" directive:
listen       80 ssl;



RUNNING THE NGINX -------------------------------------------------------------

!IMPORTANT!
Most of this step is optional, and just for learning.
If you just want to get to the part, 
where I write what we need for WordPress to work,
jump to the next Block "NGINX AND WORDPRESS"

Start the Server by running:
nginx

Interact with it through:
nginx -s <signal>
<signal>:
    stop — fast shutdown
    quit — graceful shutdown
    reload — reloading the configuration file
    reopen — reopening the log files

Connect to your Server by writing this into your browser:
http://<ip>:<port>
<ip>: Ip Adress you specified earlier for the listen directive
<port>: Port specified in the same way
Example: http://127.0.0.1:443

You can access your Locations here by putting their name after the previous text.
Example: http://127.0.0.1:443/home

This will likely do nothing, since the Server tries to find the index file,
when you only specify a directory.
Here, this would be </homes_root>/home/index.html
</homes_root>: The root specified for the /home Location

You can now visit any files in your Locations connected directory, 
by writing its name at the end of the adress.
http://127.0.0.1:443/home/file.txt

If you always get 403 error, makes sure the permissions are correct.
That means (e)x(ecute) permission for all directories, 
and r(eading) permission for the file.
Its very likely, that your /home/<user> directory does not have execute permissions for all>
(To fix this look into Linux file permissions with chmod and ls -l)

If you get 404, despite putting all the paths correctly, 
try looking into /var/log/nginx/error.log
You should see something like:
2025/11/18 16:56:42 [error] 9304#9304: 
*1 open() "/home/vboxuser/Desktop/script.sh" 
failed (2: No such file or directory), 
client: 127.0.0.1, server: , request: "GET /script.sh HTTP/1.1",
host: "127.0.0.1"
Take a look at the path its trying to open, and check if that is where your file really is.
You can also try to look into /var/log/nginx/access.log,
if it holds any usefull information.



NGINX WITH WORDPRESS ----------------------------------------------------------

Helpfull links:
https://www.ionos.com/digitalguide/hosting/blogs/wordpress-nginx/
Basically the same thing that I am going to explain here,
but without reasoning, why its done as such.

A great example of a config that works with Wordpress,
is nginx-wordpress.conf, which sould be in this directory.
Look at it, as you read this block, and you should understand everything.

In order to get Nginx and Wordpress to work hand-in-hand,
we need to specify a few different things.

Our Server will need to relay the Requests made to Wordpress.
To do this, we need the root to be the directory of our wordpress,
the way it is specified in the Wordpress Container.
Example:
root   /var/www/html/example.com/wordpress

This is also a good point, 
to mention that if you specify a root in the server block of your config,
it applies to all the Locations, that dont have a root specified.
I reccomend doing this, since it makes your life much easier.
Also, it allows you to still have some files in your NGINX Container,
that you can specify, by writing a different root in an extra Location.

Another thing you should specify, is what file to service,
if the user goes into a directory instead of a file.
For this, we write:
index	index.php index.html index.htm;
into our server block.
This way, first we will try to give the php file,
(which is what wordpress needs)
then any html or htm files, if no php is found.

This is optional, but recommended.
You can also add a maximum size, that Requests to your server may be:
client_max_body_size 500M;
(in server block)
Here we specify that the client may only make Requests up to 500Mb.

You should also specify, in which way to work with normal files,
that come to your '/' Location.
Add this in your / Location block:
try_files $uri $uri/ /index.php?$args;
This will first try to service any file that you specified.
But if you specified the php script, 
(The followign is speculation, i am not sure this is how it works)
then the query part of your Request is given as arguments to this script.
Regardless, this is required for php to work.

This is optional:
You should also add the /favicon.ico and /robots.txt
Locations, as specified in nginx-wordpress.conf.
Theese are just there, to remove some of the clutter,
that you would get in your logs, because of how websites send Requests.
Any Request always looks for a favicon.ico, and throws warning,
if it cannot find it, so we just make a dummy one, to silence it.
/robots.txt is what search engines look for,
and it acts very similar to favicon. Silence it, ignore it, fix it.

Now, this is MOST IMPORTANT.
We have to add a
location ~ \.php$
This means, we make a new Location, that services certain Requests.
Usually we would write something like /folder,
meaning that this Location should service any Requests to /folder.
However, here we specify, that we are using a regex (regular expression).
The ~ indicates, that a regex follows, which specifies the uris to service.
We start by escaping the ., by writing a \.
In Regex, a regular . would mean a wildcard.
But we actually mean a normal ., which is why we escape it.
We end the whole block with a $, which says, 
that this is the end of the input.
So this location services any file, that ends in ".php".

In that Location, we need to specify the following three lines:
1) To "include    fastcgi_params;"
This copy pastes that file, which allows us to use fastcgi.
Not sure how important this is.
2) "fastcgi_pass wordpress:9000;"
This is most important.
Here, we tell fastcgi to handle this Request,
which redirects this Request into our Wordpress Container, 
on the port 9000.
The exact name of your wordpress Container matters here.
It should be the name of your wordpress service in the docker-compose.
Make sure, that whatever port you specify here, 
you also later set your wordpress Config to.
3) "fastcgi_param  SCRIPT_FILENAME $document_root$fastcgi_script_name;"
Not really sure what this does, but it looks like its identfying the name,
of the file we want to execute, and stores the rest of the uri as parameters.

Also, the IONOS recommends this Location:
"location ~* \.(js|css|png|jpg|jpeg|gif|ico)$"
Which again, uses a regex to say:
(Case insensitive)
Any file ending in one of the following extensions.
It makes a Cookie for them, and caches those files.



RUNNING NGINX with Docker -----------------------------------------------------

Lots of information will be relevant at different points.
So things marked [1] will relate to other things marked with [1].

What we need:
Files to service as webpages [1]
[Optional: Nginx Configuration file]
Server Configuration file
SSL Certificate[2] + SSL key[3]

Nginx Configuration file (./nginx_configs/nginx.conf)
Your file needs to include your server config.

The Server Configuration file (./server_configs/minimal.conf)
Needs to be set up according to the instructions above.
Make sure that your Locations have the right root folder[1].
Remember to configure a port[4].
Set up ssl for the listener and ensure you use the 
ssl_certificate[2] and ssl_certificate_key[3]

SSL Certificate[2] + SSL Key[3]
Create them according to the instructions above

Now our Dockerfile needs to start by installing the NGINX (see above)
Then we create the folder for our ssl stuff, and
copy the certificate[2] and key[3] from our folder into the Container.
We delete whatever old configs and html files there are for the nginx,
and copy our new ones to there instead.
This means copying all the html files, where you want your root [1]
Then make sure to EXPOSE your chosen port, [4]
so the caller can interact with your docker through it.

Now, normally when the nginx is run, it is ran as a daemon.
This means it runs as a background process.
However, when a Docker runs, it executes its CMD,
and when the process started by this stops, 
then the Docker stops running as well.
So we need to specify, that our NGINX should be ran as a main process.
This binds the lifecycle of our NGINX to the one of the Container.
So now our NGINX doesnt finish prematurely.
That is why we write:
CMD ["nginx", "-g", "daemon off;"]

Now construct our Container with 
docker build -t <container-name> <path>
<container-name>: The name for your Container.
I recommend just calling it nginx
<path>: The path, where you have all the files mentioned above.
Example:
docker build -t nginx .

Then we can run the Container with:
docker run -d -p <host_port>:<container_port> <path>
<host_port>: A port you can choose on your host machine to connect through.
So basically the number you write after "https://localhost:"
I recommend keeping it the same as your container_port.
<container_port>: Port[4] that your NGINX is running on
<path>: Wherever building stored your Container
Example:
docker run -d -p 443:443 docker.io/library/nginx

Now you can check if your server is running by going to:
https://localhost:<host_port>

If the page is not found, make sure you chose the right host port.
I found that when pressing a button that redirects me,
it goes to https://localhost:<container_port>,
which wont work if container_port and host_port differ.
You will have to retype the host_port in the search bar manually.

To stop your NGINX, run:
docker ps
to show the currently running dockers and note the Container ID.
Then run
docker stop <Container ID>

Sometimes the Docker proxy keeps the port open.
To fix this, remove the docker, first run:
docker ps -a
Check if any Container has a "PORT" they use.
Note their Container ID and run:
docker rm <Container ID>
