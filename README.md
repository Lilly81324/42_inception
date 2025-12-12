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
Change VOLUME_DIR in Makefile and in .env

# Resources
- Writing a good-looking Readme.md\
-> [Github Documents](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#line-breaks)
- Using a Docker Compose file\
-> [Docker.com](https://docs.docker.com/reference/compose-file)
- Using the `docker compose` command\
-> [Docker.com](https://docs.docker.com/reference/cli/docker/compose/)
- Using and Configuring the NGINX\
-> [Nginx.org](https://nginx.org/en/docs/)
- Making a startup script for MariaDB
-> [Mariadb.com](https://mariadb.com/docs/platform/mariadb-platform-quickstart-guides/security)
- Using NGINX, MariaDB and Wordpress together\
 -> [Ionos.com](https://www.ionos.com/digitalguide/hosting/blogs/wordpress-nginx/)



# Project description


A project at 42 Wolfsburg introducing the concept of Dockers

For step-by-step tutorials and notes on how to do this project,
take a look at the "helpfull" folder, and follow the Readme.txt

This project was designed to introduce students to the Concept of Dockerization, in order to familiarize them with real working enviroments.
Another main point of this exercises was to learn about using secret files and including them securely in the Containers, by using .env files and enviroment variables.
Students are also supposed to learn about using different, existing services to create a bigger project, instead of writing everything from scratch every time.
For example, we use the nginx, instead of using our own webserv project.