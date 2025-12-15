# Provided Services:
This project provides a listening webserver with a configured Wordpress Webpage.
This service is available through a web browser navigating to https://sikunne.42.fr

# Project Control
### Starting
Required before starting:
- A .env file with credentials 
- A public and a private ssl certificate
- An entry in /etc/hosts with the target Url

**Option 1 (recomended)**
- Run the startup script, if available:
    ```
    chmod +x startup.sh ; ./startup.sh
    ```

**Option 2**
- Look into secrets/Readme.txt to see how to configure the .env and ssl
- Then go into your /etc/hosts file, and add a line like this:
    ```
    127.0.0.1    sikunne.42.fr    www.sikunne.42.fr # Inception by Lilly81324
    ```
    So that when we go to that page, our system knows where to send the Requests to.

The Makefile will automatically copy those files where they need to be.


To compile / build the Images for the Containers, run:
```
make
```
To start the Containers and services, run:
```
make run
```

### Stopping

The following Commands will execute the ones with lower numbers then them.\
(So "stop" only stops, but "fclean" stops, cleans and fcleans)

1. `make stop`\
Stops the Containers and services from running
2. `make clean`\
Deletes all Inception related Containers
3. `make fclean`\
Deletes all Inception related Images and Volumes

### Uninstalling

To uninstall, simply execute:
```
make fclean
```
Then go into /etc/hosts and delete all lines that are marked with \
`# Inception by Lilly81324`
which usually looks like this, unless you change the url:
```
127.0.0.1   sikunne.42.fr  www.sikunne.42.fr # Inception by Lilly81324
```
Finally, delete the Inception repository on your machine. (This folder)


# Accesing Services

Go into the browser of your host machine, and head to:\
[https://sikunne.42.fr:443](https://sikunne.42.fr:443)\
Here, you can log in with the data specified in your .env file.
> [!NOTE]
I reccomend logging in as root and looking through the settings.

# Credentials
Our env file needs theese parameters set, to work:

x=____ means that x may be chosen by the user\
x=y means that x has to have the value y to work
```
VOLUME_DIR=____
E_MDB_DBNAME=inceptionDB
E_MDB_PORT=3306
E_MDB_ROOT_PWD=____
E_WP_ROOT_MAIL=____
E_MDB_USER=____
E_MDB_USER_PWD=____
E_WP_MAIL=_____
```
Most data can be chosen freely, as long as it matches `export`s syntax.\
But VOLUME_DIR must be a valid path, and the Makfile must be set to the same value.\
E_WP_ROOT_MAIL may not be E_WP_MAIL and vice versa, but both have to be valid email addresses.

# Health Report
1) Check if all Containers are running with:
```
make show
```
Under the "service" column, you should see:\
(Not neccesarily in this order)
```
SERVICE
mariadb
nginx
wordpress
```
2) Check logs, replace TARGET with wordpress, nginx or mariadb, to check each service
```
docker logs TARGET
```
3) Enter a Docker, replace TARGET with wordpress, nginx or mariadb, for each service
```
docker exec -it TARGET bash
```

### Debugging:
- nginx: 
    - If it encounters an error, it usually just keeps crashing, which you would see, if you tried to exec into it. 
    - It is very likely to work with the html files from the bonus, so to check if the nginx is working, simply try to see if you can access the html files. \
    In the host machine, head to ```https:sikunne.42.fr:443/static```\
    and look around to see if everything works normally
- mariadb:
    - Usually struggles with the startup script, and its template for that.
    Exec into it, and print out the \
     `/var/simple/tools/init.sql` \
     that was generated.\
    Check, if it has all the fields from the template set to the variables you set in your .env
    - To check if the Database is up, exec into it, and then run this, replacing USER with either root, or the user from .env, then pressing Enter and then putting in whatever password you created for that user.
        ```mariadb -u USER inceptionDB -p```\
        If you see something like\
        ```MariaDB [inceptionDB]> ```\
        then the Database is set up correctly.\
        (`\q` to exit mariadb)
- wordpress:
    - The most likely culprit, luckily it is quite vocal in the docker logs\
    - `PHP Warning:  Undefined array key "HTTP_HOST"`\
    Is a known error, and can be ignored
    - If you get 502 Bad Gateway when checking the website, then Wordpress simply hasnt finished setting up, and you need to wait a bit (10 seconds at MOST)
    - Its possible the script fails, to verify this, exec into the Container, and run ./tools/run.sh \
    This should show you, if anything fails.\
        ```[12-Dec-2025 19:02:23] ERROR: unable to bind listening socket for address '0.0.0.0:9000': Address already in use (98)```\
        Is expected and good, if it shows up.
    That means that the CGI is running currently.
