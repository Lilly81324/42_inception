***This project has been created as part of the 42 curriculum by sikunne***

# Description
### General Scope
The students are tasked with creating a secure Docker Network, that can service a working Wordpress website.
### Goals
- Teaching students Dockerization
- Familiarizing students with realistic working enviroments
- File security and password management through use of .env files
- Using existing services instead of writing all from scratch
### Methods
The project should be managed with a Makefile, as well as one docker compose file and several Dockerfiles.
The central idea is, using 3 Containers,
each containing only one service, while keeping them isolated in their own network.
- There will be one Entrypoint, into the NGINX Container,
which will be redirecting Http Requests to the Wordpress Container.
- The Wordpress Container will be using php-fpm to execute Php Scripts, based on received Requests, while having MariaDB take care of data storage.
- The MariaDB Container will be used as a Database that controls and tracks multiple different users, tables and other data required by Wordpress.\

Additional Services may be used for Bonus Points, as long as they are in the scope of the project

# Instructions
This will give a brief overview about what is needed for each step.

> [!TIP]
> For more basic information, look at USER_DOC.md

> [!TIP]
> If you are a developer looking to change more complex things about this project, look at DEV_DOC.md

### Prerequisites
In order to use this proect, you will need:
- A system using Linux\
(Sorry Windows users, but the subject doesn't allow for compatibility)
- Sudo (Admin) Access\
(For simplicities sake, run `su` and switch to your super user, before following any of the instructions below)
- Packages: git, bash, make, curl, tee, docker\
To quickly install all the required packages, run:\
```
chmod +x install_pre.sh ; ./install_pre.sh
```
> [!WARNING]
> How are they supposed to run that script, if they dont have anything downloaded yet?
Or manually run:
```
sudo apt update ;
sudo apt install --yes git make curl coreutils ca-certificates ;
sudo install -m 0755 -d /etc/apt/keyrings ;
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc ;
sudo chmod a+r /etc/apt/keyrings/docker.asc ;
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update ;
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```


### Installation
Download the Repository with either
```
git clone https://github.com/Lilly81324/42_inception.git
```
or 
```
git clone git@github.com:Lilly81324/42_inception.git
```

Then move into the directory with
```
cd 42_inception
```

### Compilation
First, choose one of the 2 options to generate your Configuration

- (Recommended)\
    **Run the startup script for a quick and well documented Configuration**
    1. Run this and follow the instructions:
    ```
    chmod +x startup.sh ; ./startup.sh
    ```
- (Advanced)
    **Create and adjust your own files**
    \1. Head into the "secrets" folder
        ```
        cd secrets
        ```
    \2. Take a look at the Readme.txt there and either follow it, or this guide
    \3. Come up with a unique and long passphrase, replace the REPLACE_ME with that phrase below, and run that command
        ```
        openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj "/CN=REPLACE_ME" -keyout ./server.key -out ./server.crt
        ```
    \4. Copy paste the template.env file, and call it just ".env"\
        (You might need to activate "Show hidden files" in your file browser)
    \5. Apart from VOLUME_DIR, come up with passwords, usernames, and emails, and replace the blank spaces with them.\
    **You may only use a-z, A-Z, 0-9 and underscore _ as characters!**
    6. Choose a folder on your device, where to store and access the Webpages.\
    **The folder should be empty, but does not have to exist already**\
    (I reccomend something like /home/your_user/data.)
    7. Copy the absolute path of this folder, ("/home/.../data") making sure it does NOT end in a /.
    8. Put this path into your .env file and set the VOLUME_DIR to that value\
    (Example: VOLUME_DIR=/home/me/data)
    9. Go into the Makefile at the root of this repository, and in line 14, replace the value for VOLUME_DIR with your copied path\
    (It should by default set be to /home/sikunne/data, replace that)

### Execution
After creating your config files in the last step,
go back to the repositories root.
To crate the Images, run:
```
make
```
To start your Containers, run:
```
make run
```

Now you can head to https://127.0.0.1:443 to view your Wordpress page.
Congratulations, you did it.

To stop the Containers from running, run
```
make stop
```

To stop your Containers, and delete the Containers, while keeping your data and the Images, run
```
make clean
```

For a total Deletion, run 
```
make fclean
```
This will stop the Containers, delete the Dockers, delete the Images, and all the data of the Containers on your host machine.

If you are uncertain about something, run
```
make help
```

# Resources
### Links
- Writing a good-looking Readme.md\
-> [Github Documents](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#line-breaks)
- Using a Docker Compose file\
-> [Docker.com](https://docs.docker.com/reference/compose-file)
- Using the `docker compose` command\
-> [Docker.com](https://docs.docker.com/reference/cli/docker/compose/)
- Using and Configuring the NGINX\
-> [Nginx.org](https://nginx.org/en/docs/)
- Making a startup script for MariaDB\
-> [Mariadb.com](https://mariadb.com/docs/platform/mariadb-platform-quickstart-guides/security)
- Using NGINX, MariaDB and Wordpress together\
-> [Ionos.com](https://www.ionos.com/digitalguide/hosting/blogs/wordpress-nginx/)
### Usage of AI
[ChatGpt](https://chatgpt.com/) was used in this project.\
The purpose of this, was to help with the learning process, while keeping the direct solutions to a minimum.\
To facilitate this, every chat was preceeded with a variation of the prompt:
`
Dont give direct solutions, but rather give ambiguous hints, putting LEARNING from this project before SOLVING it
`
AI was used in order to:
- Give examples, explaining the new concepts of this project, by comparing them with familiar ones\
(Such as Docker Building vs Compilation, or docker-compose vs Makefile)
- Feedback configurations I wrote\
(After testing and creating a working configuration)
- Analzye and evaluate long terminal outputs when debugging \
(Only when output exceeded reasonable lengths)
- Solve obscure issues, that official Documentation does not answer \
(WP-CLI documentation is VERY sparse)



# Project description
This project was written as part of the [42 Wolfsburg](https://42wolfsburg.de) Core Curriculum.\
I wrote all the code on this on my own, and my intra is "sikunne".
(Well it might change soon, idk yet)\

The project uses a Makefile, which uses the docker compose command, to work with a docker-compose.yml file.
The Docker compose file sets up a Docker Network and 3 different Volumes.
Theese Volumes are folders, that are accesible on the host machine, and will be used to store the Projects Data.
The network is isolated from the host machine, except for one port (443).
The Docker Compose will set up 3 (+1 Bonus) Containers, by going into the srsc/requirements folder, and then into the folder for the specific service.
There, the Dockerfile is used to create an Image.
This Image is like how a Virtual Machine works,
and simulates a tiny working Computer, by leeching off the host machines hardware.
They all run Linux>Debian>Bookworm, because it is lightwight,
and the subject specifies to use the [penultimate](https://dictionary.cambridge.org/de/worterbuch/englisch/penultimate)
version of Debian or Alpine.
Each Container has a different purpose, and runs 1 process each.
- nginx: Runs a webserver, listening to Http Requests going to Localhost on port 443. Redirects Requests to Php files to the Wordpress Container. Also has access to the Volume maintained by the html Container.
- html: Sets up very basic html pages in a Volume, terminating once done.
- mariadb: Database, which is used by Wordpress, in order to track things like Users, Posts, Messages, etc.
- wordpress: Starts by configuring a Wordpress page. Then runs the php-fpm command to create multiple running worker threads, which handle the CGI from the Php Files, that get requested by the Nginx.


There is 2 major concepts to understand when working with Dockers:
Buildtime and Runtime.
They are very similar to how those terms work with C programs.
All the parts of the Dockerfiles, except for the CMD or ENTRYPOINT are ran here.
This happens, when you run docker

A project at 42 Wolfsburg introducing the concept of Dockers

For step-by-step tutorials and notes on how to do this project,
take a look at the "helpfull" folder, and follow the Readme.txt

This project was designed to introduce students to the Concept of Dockerization, in order to familiarize them with real working enviroments.
Another main point of this exercises was to learn about using secret files and including them securely in the Containers, by using .env files and enviroment variables.
Students are also supposed to learn about using different, existing services to create a bigger project, instead of writing everything from scratch every time.
For example, we use the nginx, instead of using our own webserv project.