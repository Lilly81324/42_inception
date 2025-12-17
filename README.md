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
- The MariaDB Container will be used as a Database that controls and tracks multiple different users, tables and other data required by Wordpress.

Additional Services may be used for Bonus Points, as long as they are in the scope of the project

# Instructions
This will give a brief overview about what is needed for each step.

> [!NOTE]
> For more basic information, look at [USER_DOC](USER_DOC.md)

> [!NOTE]
> If you are a developer looking to change more complex things about this project, look at [DEV_DOC](DEV_DOC.md)

### Prerequisites
In order to use this project, you will need:
- A system using Linux\
(Sorry Windows users, but the subject doesn't allow for compatibility)
- Sudo (Admin) Access\
(For simplicities sake, run `su` and switch to your super user, before following any of the instructions below)
- Packages: bash, make, docker
> [!TIP]
> If you are using Debian, just download the repository, head into the folder containing the install_pre.sh and run:  
`chmod +x install_pre.sh ; ./install_pre.sh`

If you are using another Linux Distro, follow this [guide](https://docs.docker.com/engine/install/) to install Docker.
And then install the package for Makefiles, as well as the bash shell\
**I can't guarantee that this project works on other Distros**


### Installation
Download the Repository with either
```
git clone https://github.com/Lilly81324/42_inception.git
```
or 
```
git clone git@github.com:Lilly81324/42_inception.git
```
or hit the green "Code" button at the top, \
click "Download ZIP",\
unzip the file where you want it.\
\
Then navigate into the folder that has actual files via Terminal.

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
    1. Head into the "secrets" folder
        ```
        cd secrets
        ```
    2. Take a look at the Readme.txt there and either follow it, or this guide
    3. Come up with a unique and long passphrase, replace the REPLACE_ME with that phrase below, and run that command
        ```
        openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj "/CN=REPLACE_ME" -keyout ./server.key -out ./server.crt
        ```
    4. Copy paste the template.env file, and call it just ".env"\
        (You might need to activate "Show hidden files" in your file browser)
    5. Apart from VOLUME_DIR, come up with passwords, usernames, and emails, and replace the blank spaces with them.\
    **You may only use a-z, A-Z, 0-9 and underscore _ as characters!**
    6. Choose a folder on your device, where to store and access the Webpages.\
    **The folder should be empty, but does not have to exist already**\
    (I reccomend something like /home/your_user/data.)
    7. Copy the absolute path of this folder, ("/home/.../data") making sure it does NOT end in a /.
    8. Put this path into your .env file and set the VOLUME_DIR to that value\
    (Example: VOLUME_DIR=/home/me/data)
    9. Go into the Makefile at the root of this repository, and in line 14, replace the value for VOLUME_DIR with your copied path\
    (It should by default set be to /home/sikunne/data, replace that)

Then go into your /etc/hosts file, and add a line like this:
```
127.0.0.1    sikunne.42.fr    www.sikunne.42.fr
```

### Execution
After creating your config files in the last step,
go back to the repositories root.
To **create** the Images, run:
```
make
```
To **start** your Containers, run:
```
make run
```

Now you can head to https://sikunne.42.fr:443 to view your Wordpress page.
Congratulations, you did it.
> [!NOTE]
> The browser will complain about an unsecure website. In Firefox, click Advanced > Visit anyway\
> This happens, because the ssl certificate we have created is not officially certified

To **stop** the Containers from running, run
```
make stop
```

To stop your Containers, and **delete** the Containers, while keeping your data and the Images, run
```
make clean
```

To stop the Containers, delete the Dockers, delete the Images, and all the data of the Containers on your host machine, causing a **total deletion**, run:
```
make fclean
```

If you are uncertain about something, run
```
make help
```

# Resources
### Links
- Writing a good-looking Readme.md\
-> [Github Documents](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#line-breaks)
- Seeing Markdown Formatting without 1000 commits\
-> [Markdown Live Preview](https://markdownlivepreview.com/)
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
`\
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
(Well it might change soon, idk yet)

### Design choices
This project uses Docker, Mariadb, and Wordpress, because the subject told us, that we have to use them.
They are also great, free to use, lightweight systems that mesh well together.

For the Docker Images I chose to use Debian, as I was already plenty familiar with that Distro, as well as the subject only allowing us to use either Debian or Alpine.

### Sources
Im not sure what the subject wants to know about sources, that isnt already linked in [Resources](#resources).
I guess some of the sources I also use are:
- ssl: to generate an ssl certificate for TLS in the nginx
- wp-cli: For automatically setting up the core of Wordpress as well as some funny pages.
- bash/shellscript: For some runtime scripts, to make use of them running multiple concurrent commands in a Runtime enviroment
- Markdown: To create files like this one
- Git: For uploading files, so they survive me breaking 3 seperate VMs (whoopsies)
- VSCode: For easier writing and reading of code
- Vim: For a lightweight Text Editor that doesn have an aneurysm when it is ran as root
- My old webserv project: to canibalize some of the html files for bonus points

### Comparison of Concepts
The subject wants us to explain what theese concepts are, to make sure we have understood the asignement.

**Virtual Machines vs Docker**\
<ins>Similarities</ins>\
Both use existing Hardware to simulate a seperate working machine on the existing Host PC\
<ins>Differences</ins>\
A Virtual Machine starts a whole operating system, including subprocesses, daemons, installs usefull software like a browser, and sets up an enviroment for a human.
A Docker sets up the bare minimum, so the filesystem, core utility packages, while not launching any processes unless asked for.
VMs also set up a working Connection to the Internet and outside machines, while a Docker stays isolated.

**Secrets vs Enviroment Variables**\
Not really sure what they want from us here\
<ins>Similarities</ins>\
Both may include data from .env files\
<ins>Differences</ins>\
Enviroment Variables hold other information as well, that doesnt have to be secret.
The main difference however, is that Enviroment Variables are only exposed in whatever enviroment they are, which limits their scope and makes them much more secure then a simple file containing passwords.
However, enviroment Variables need to be set up somewhere, which eventually requires a file containing secrets in some form.

**Docker Network vs Host Network**\
<ins>Similarities</ins>\
Both are Networks, allowing Tcp Connections between different machines, in that network.
Inside, communication is easy, but contact to the outside is impossible, unless initiated from the inside\
<ins>Differences</ins>\
While the Host Network is connected to the Internet, and thereby to the entire world,
the Docker Network is only conecting the Dockers to the other Dockers in that Network.
The only exception to that is, when a Port is exposed and mapped through the use of Dockerfiles.

**Docker Volumes vs Bind Mounts**\
<ins>Similarities</ins>\
Both end up as a folder in the Container, giving it an additional mounted path.\
<ins>Differences</ins>\
Docker Volumes are created before Buildtime, which allows the usage of them inside Dockerfiles.
However, Bind Mounts are only created after Buildtime, and after Runtime\
(more on this below)\
This means that any interaction with Bind Mounts during Buildtime becomes void as soon as Runtime occurs.
Interaction with Docker Volumes happens in Dockerfiles.
Interaction with Bind Mounts happens in runtime scripts.
> [!WARNING]
> So it turns out using BIND mounts is WRONG for this project.\
I had thought they were the only way to bind a Container to the host machines file system.\
But during the eval, it is required that you use VOLUMES, and not MOUNTS.\
There is a way to change, where Volumes are stored, if you are curious, take a look at the srcs/docker-compose.yml


### Description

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
Buildtime and Runtime.\
They are very similar to how those terms work with C programs.

### Buildtime
This starts when you run
```docker compose build``` or ```docker build```

**Volumes**\
The Docker Compose File handles any named (non-BIND) volumes, then runs the Code in the Dockerfile,
as part of creating the Image.

**Execution**\
This executes all the Code apart from the CMD or ENTRYPOINT at the end.
It essentially creates the Containers, and their filesystems, as well as copying and editing any files as specified in the Dockerfile.

### Runtime
Once all Images are built, they can be run with
```docker compose up```
or
```docker run```

**Volumes**\
This starts by creating any BIND volumes~~, which we have in our case~~.
It mounts the folders we specified to each other, making us able to interact with the Docker directly.\
(Which kind of defeats the whole point of using a Docker)\
This means, that if we have for example, the Docker mounting its /var/lib/mysql to the host machine through a Volume,
that folder will be deleted, and recreated.\
Meaning, that all the contents of that folder are gone.\
This is the major reason, why I am doing most of the file work in shellscripts.\
Because anything the Dockerfile does to that directory, happens before the Volume is "created".\
Meaning that any work on BIND volumes in a Dockerfile is pointless.\
This is an issue for example, because MariaDB, when being installed, uses that folder, to store some basic tables that it needs to operate.\
~~Which means, that now our shellscript has to create theese files again. (Luckily there is a command for this)~~
> [!WARNING]
> So it turns out using BIND mounts is WRONG for this project.\
I had thought they were the only way to bind a Container to the host machines file system.\
But during the eval, it is required that you use VOLUMES, and not MOUNTS.\
There is a way to change, where Volumes are stored, if you are curious, take a look at the srcs/docker-compose.yml

**Execution**\
After the Volumes are mounted, the CMD and ENTRYPOINT inside the Dockerfiles are executed, and seen as primary process of that Container, mirorring its lifetime.
SO when the CMD ends, so does the Container.\

Another thing that happens at Runtime, is the usage of Enviroment Variables.
The Docker Compose is capable of reading out a .env file, and if we write it down, then we can store the values of those variables in enviroment variables.
Theese only show up, in whatever happens at runtime.
Meaning, if you run:
```
docker exec -it mariadb bash
```
You will be in an enviroment with those variables.
Also, they are available in shellscripts, as those happen in runtime as well.

### Why this matters
A critical issue one should keep in mind, is that some of our services depend on one another.
During Buildtime, its easy to handle this, as docker compose as the "depends on" directive.
However, once we run our Containers, nothing is controlling, when one shellscript or command runs, before another.\
This is critical for things like when Wordpress starts running, before MariaDB could create the Database for Wordpress.
This means Wordpress will fail, as it cant find the Database, and most following commands will likely fail as well.
Maybe on following restarts it will succeed, as the database exists then, but thats really not guaranteed.
So I added a sleep loop in the wordpress script, that waits until mariadb has started its main process.
To be honest, im not sure why it works, it really shouldn't.
However, it does for some reason.