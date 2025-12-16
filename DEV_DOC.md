# Enviroment Setup
### Basic Setup
For a basic setup, look at the [README.md > Installation](README.md#Installation)
or at [USER_DOC.md > Project Control](USER_DOC.md#project-control)

You need a .env file, a ssl certificate and key in the secrets folder.
You also need an entry to localhost in your `/etc/host` file.

### Advanced Setup

For anything working with the .env file or the ssl certificate, keep in mind, that the `secrets` folder is only the backup location for them.\
If there are no files in the target directory, then it will copy the backup to the target.\
However, the backup does not overwrite.
So when editing the .env file, make sure to change the one in the target directory (srsc/env)

Backup file     -> Target file\
`secrets/.env` -> `srcs/.env`\
`secrets/server.*` -> `srcs/requirements/nginx/tools/ssl/server.*`

#### Setting up more Enviroment Variables:
- Add a new line with an entry in the format `VAR_NAME=VAR_VALUE`
    in your `srcs/.env` file
- In the service block of your target service, add the `enviroment` block if it doesnt exist,
and then in it, add your variable as `NEW_VAR_NAME: ${VAR_NAME}`\
(Take a look at existing Variables)\
NEW_VAR_NAME will be the name of your enviroment variable, while VAR_NAME is just there for transferring information
- Now [open a Terminal](#interacting-with-existing-containers) in your Container and run `env` to show the enviroment variables there

# Building & Launching
### Basic Setup
For basic building, look at the [README.md > Installation](README.md#Installation)
or at [USER_DOC.md > Project Control](USER_DOC.md#project-control)\
Quickstart:\
```chmod +x startup.sh ; ./startup.sh```\
```make```\
```make run```

### Advanced Setup

#### Changing the domain:
If you dont want the domain in your browser to be sikunne.42.fr and instead want your own domain, then go to each instance of the old url and replace it with your new one.

**Required:** (Changing url)
- Path in `srcs/requirements/bonus/html/tools/static/index.html` file (line 25)
- The server_name in `srcs/requirements/nginx/conf/nginx.conf` (line 38)
- The reference paths in `srcs/requirements/wordpress/tools/homepage.html` reference paths (lines 12, 16, 22)
- The wordpress `srcs/requirements/wordpress/tools/run.sh` shellscripts url (line 37)
- Add or change the entry in `/etc/hosts` (line ?)

**Optional:** (Changing filesystem names)
- HOST_URL in `startup.sh` (line 25)
- Value of VOLUME_DIR in `Makefile` (line 14)
- The Output of the `Makefile` (line 77)
- Volume names in `srcs/docker-compose.yml` (lines 24, 35, 63, 64)
- Value of VOLUME_DIR in `srcs/.env` and `secrets/.env` (line 2)
- The root path in general and for the /static Location in `srcs/requirements/nginx/conf/nginx.conf` (lines 36, 77)
- Path in `src/requirements/bonus/html/Dockerfile` (line 5)
- Paths in `src/requirements/bonus/html/tools/run.sh` shellscript (lines 5, 8)
- The wordpress `srcs/requirements/wordpress/tools/run.sh` shellscripts paths (lines 3, 24)


# Container Management
It is recommended to use the Makefile to interact with the Containers.
Use 'make help' to list all you can do.

Launching and using Containers through their own Dockerfile manually is highly discouraged, as this wont work, due to not working with the network, volumes and enviroment variables, that the Container needs.

### Interacting with existing Containers
It is recommended to be in the folder of the `srcs/docker-compose.yml` for theese commands.

- **Show ALL running Containers**\
    ```docker ps```

- **Show ALL running project-related Containers**\
    ```docker compose ps```

- **Show ALL Images**\
    ```docker images```

- **Run a command in a Container**\
    ```docker exec NAME CMD```\
    NAME = Name of the Container (docker compose ps -> "NAME")\
    CMD = command to execute\
    Example: `docker exec nginx ls`

- **Open Terminal in Container**\
    ``` docker exec -it NAME bash```\
    NAME = Name of the Container (docker compose ps -> "NAME")\

- **Show Logs of Container**\
    ```docker logs NAME```\
    NAME = Name of the Container (docker compose ps -> "NAME")

- **Stop running Container**\
    ```docker stop NAME```\
    NAME = Name of the Container (docker compose ps -> "NAME")

- **Delete existing Container**\
    ```docker rm NAME```\
    NAME = Name of the Container (docker compose ps -> "NAME")

- **Delete Image**\
    ```docker rmi NAME```\
    NAME = Name of the Image (docker image -> "IMAGE")

- **Delete ALL project related Images**\
    ```docker compose down --rmi all```

# Project data
As part of the pre-startup configuration, the user will have created a .env file, and in there have set a VOLUME_DIR variable.
The path set in there, which should also be present in the Makefile in line 14, is where the project data is stored.

The folders are created during make, make build, make run, make rebuild, make re or make rerun.\
The folders are deleted with make fclean.

The data is transported and created inside the folders during Docker Runtime, so when `docker compose up` or `docker run` is ran.

The project also has data it sets in /etc/hosts.
Its usually only one line, configured to whatever url you chose for Inception\
(By default: sikunne.42.fr)

All data persists forever by default.
For deleting all project related data, look at:\
 [USER_DOCS.md > Project Control > Uninstalling](USER_DOC.md#Uninstalling)
