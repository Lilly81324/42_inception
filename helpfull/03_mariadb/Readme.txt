Usefull links:
Guide for a quickstart script for MariaDB:
https://mariadb.com/docs/platform/mariadb-platform-quickstart-guides/security

-------------------------------------

Install MariaDB with
sudo apt update
sudo apt install mariadb-server

Now you will need an Instruction Sheet, 
which tells your MySQL, how to set up the Database you want.

There are two (+1) ways to do this.

(0 - dont do this!
Create a file like template.sql, 
except replace the variables with the values you want.
Then in your Dockerfile COPY this file directly into your Docker.
YOU SHOULD NOT DO THIS, because everyone who can see your repo,
or the file, can connect to your database, and wreak havoc.
More importantly however, 
the 42 subject counts publicly accesible secrets an instant fail!)

The real two methods to do this, require some more explanation first.
In your docker-compose you can specify "Enviroment vairables",
by writing the 'enviroment:' keyword into each service.
(Look at docker-compose.yml for examples)
Theese variables are going to be in the enviroment, 
when your Container RUNS.
Not when your Image is being built.
But basically, anything that happens in CMD,
will have access to theese Enviroment Variables.
However, writing our secrets and passwords into the docker-compose,
is just as dumb as writing them into the sql file directly.
Luckliy, thats what the .env is for.
(Take a look at 05_env->notes.txt)
We can use this to store our secrets securely.
The .env variables are taken in,
when the docker-compose is executed.
So any .env are substituted in the docker-compose.

Example:
.env:
    ENV_VAR=12345
docker-compose:
    enviroment:
    - DOCK_VAR: ${ENV_VAR}
In the Docker:
    echo $(ENV_VAR)
This will print "12345".

Coming back to our 2 types of generating the instruction file:

1) An template sql file
Example: template.sql, run.sh
Write an instruction sheet,
with variables named like in your docker-compose.
Then, in your CMD, instead of running the command directly,
run a shellscript, which includes the command.
However, before that, it should run:
envsubst < <path_to_template> > <path_to_result>
<path_to_template>: Path, where your template file is, with name of the file.
<path_to_result>: Path, where the result of substituting should be stored, 
                with name of the file.

2) A shellscript to generate your sql file directly
Example: run2.sh
Just have a shellscript echo all the content into a file,
using the enviroment variables accessible at runtime.
This is simpler, but I prefer 1, which is why I went with that one.


VERY IMPORTANT:
If you look at one of the scripts to generate a Database,
like db1.sql, then you might notice, 
that some variables are written in 'single quotes'.
For most variables, like passwords, 
usernames, theese quotes dont matter.
EXCEPT for the database name.
If you call it 'inceptionDB', 
then the quotes are part of the actual name.
Meaning, you wont connect to inceptionDB, 
but 'inceptionDB' (literal)
This single mistake cost me about 3 days of debugging :3

Once you have your sql file prepared, which btw should:
Set up the root password
Delete anonymous users
Delete root access from other machines
Delete the test database
Create a database for your Wordpress
Create a user (for that database), with a password 
Give that user full controll of that database
Then FLUSH PRIVILEGES to apply any changes

Then your Dockerfile/shellscript should run:
mysqld --init-file=<path_to_result>
<path_to_result>: Path and name of your generated sql file
This will start the mysql process, but with your setup script.

(Keep in mind to chmod +x your shellscripts)

--Testing your database--

To check, if your database was set up correctly,
build your Docker.
(You have to go through docker-compose, 
in order for it to receive the enviroment variables it needs.)
docker compose build
docker compose up -d
(-d for running as background process)
Then use
docker ps
To show what services are running.
Your mariadb should be here.
If its not, use
docker logs <container-name>
<container-name>: The "container_name:" field of your service in docker-compose

If your Container is running, you can go inside, by using:
docker exec -it <container-name> bash
<container-name>: The "container_name:" field of your service in docker-compose
This opens a terminal session inside your Container as root.
Take a look at your generated sql file and check if its correct.
Run
mariadb -u <user> <database> -p
<user>: The Username specified inside your sql file
<database>: Name of the Database, from inside your sql file 
Then enter the password for that user.

You should then see something like:
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 64
Server version: 10.11.14-MariaDB-0+deb12u2 Debian 12
Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.
Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.
MariaDB [<database>]> _
<database>: Name of the Database, from inside your sql file
If you see that, then your Database was (most likely) set up correctly.

Quit out by writing:
\q (Then Enter)
exit (Then Enter)
Now you should be back in your shell terminal

CREATING MARIADB ENTRIES ------------------------------------------------------

To create a table for example:
Run this, either line by line, 
pressing Enter after every line,
or by copy pasting it all in:
CREATE TABLE <name> (
    <entry1> INT AUTO_INCREMENT PRIMARY KEY,
    <entry2> VARCHAR(50),
    <entry3> INT
);
<name>: A name for the table of your choosing
<entry1-3>: Names for each column, 
			that describe what the values stand for

This creates a table of 2 ints and one string.

We can now input data in here, by writing the instruction:
INSERT INTO users (<entry2>, <entry3>)
VALUES ('peter', 90), ('parker', 60);
<name>: The tables name
<entry1-3>: Names for each column, 
			that describe what the values stand for

You can print out this table with 
SELECT * FROM <name> ;
<name>: The tables name

You can quit this by typing \q and then hitting Enter.

To run mariadb in non-interactive mode:
mariadb --user=<user> --password=<pwd> <base_name> < <input_file>
<user>: Name of the user to log in as
<pwd>: Password for that user
<base_name>: Name of the Database to log into
<input_file>: Name of the file containing the MariaDb Instructions to execute

--------------

Installing MariaDB on the Container

Usefull links:
Guide for a quickstart script for MariaDB:
https://mariadb.com/docs/platform/mariadb-platform-quickstart-guides/security

