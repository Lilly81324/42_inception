*** This project has been created as part of the 42 curriculum by sikunne ***

# Description
This project was designed to introduce students to the Concept of Dockerization, in order to familiarize them with real working enviroments.
Another main point of this exercises was to learn about using secret files and including them securely in the Containers, by using .env files and enviroment variables.
Students are also supposed to learn about using different, existing services to create a bigger project, instead of writing everything from scratch every time.
For example, we use the nginx, instead of using our own webserv project.
The idea behind the project, is to use 3 Dockers,
each containing one service, isolated from the outside except for one Entrypoint, while keeping them all in one network for communication.
We want to be able to serve fully static websites, as well as designing more with Wordpress.
To accomplish this,
one Container runs the nginx and services our Wordpress files through a web browser,
another Container runs Wordpress and allows the Execution of Php Scripts
and the last Container uses MariaDB to host a Database used to work with Wordpress.

# Instructions
Change VOLUME_DIR in Makefile and in .env

# Resources

# Project description


A project at 42 Wolfsburg introducing the concept of Dockers

For step-by-step tutorials and notes on how to do this project,
take a look at the "helpfull" folder, and follow the Readme.txt
