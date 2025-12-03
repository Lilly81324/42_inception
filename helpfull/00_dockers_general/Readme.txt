Creating a Dockerfile: (Image) ------------------------------------------------

General Description:
This file is similar to a Makefile.
We create a list of instructions, that we will use in the next steps,
to create a Container with our specifications.

Example Files:
Dockerfile_simple
Dockerfile_complex
(To use, change name to "Dockerfile")

Create a file named "Dockerfile" (Name has to be this!)
This file uses different commands, 
that are written in uppercase at the start of each line.
(FROM, WORKDIR, COPY, RUN, CMD)

Start with:
FROM <image-name>
<image-name>: Name of the Operating System image to use for the Dockerfile
(example: debian:latest)

Then you can start executing code in your Container with RUN
For example, lets set up the directory we want to work in,
and then switch to that folder, so we can work in there easier.
Add this to your Dockerfile:

RUN mkidr -p /var/folder
WORKDIR /var/folder
(note: WORKDIR already creates the directory by itself,
so mkdir is redundant)

Next, lets upload some Files to the Container, 
by copying files from our machine
Add this to your Dockerfile:

COPY <from-path> <to-path>
<from-path>: Directory with the files to copy from your local machine
<to-path>: Directory where to store the files on the Container

If you want to keep some files in the chosen directory to not be uploaded,
create a ".dockerignore" file, and use it like .gitignore files

Now, lets prepare our machine to run whatever we want it to do,
by installing the packages it needs to execute the desired code
For our example, we want to compile a C file, which requires teh "gcc" command,
which does not natively come with our chosen image.
So we need to install it by writing in our Dockerfile:

RUN apt-get update; apt-get --yes --force-yes install gcc

First we update the packages, then we install the gcc package, 
automatically agreeing to all Yes/No prompts

Now we can use our setup to compile our actual code to run.
Add this to your Dockerfile:

RUN gcc main.c -o program_name
(This is just for compiling our main.c program into a program called "program_name)

We have now fully set up the Container

So now, whenever our Container is run, lets specify what it should do.
Add this to your Dockerfile:

CMD ["<program>"]
<program> is the path to the program to execute
For example: CMD ["./program"]

At this point you have a fully working Dockerfile and can move on.
For the ones more curious, keep reading.

The CMD works similar to execve, meaning you can specify arguments like:
CMD ["<command>", <param1>, "param2"]
Also, just like execve, it gives the program control of the flow.
Meaning, that there can only be once CMD per Dockerfile, 
after which the Dockerfile ends.

CMD is different from all other parts of the Dockerfile,
because everything else is ran only once, 
on the Construction of the Container.
However, CMD is ran anytime that the Container is called.



Building a Container from an Image by using a Dockerfile: -------------------------------------------

General Description:
This act is similar to compiling a normal program.
We use the docker command, which accesses the "Dockerfile",
in order to decide what to do.
It will create a Container and execute the commands of the Dockerfile on it.

Run the following command in a directory containing a Dockerfile
docker build -t <container-name> <path>
<container-name>: Name that the Container will be stored as
<path>: Path from where to copy the files (or use as pwd for Dockerfile)

Example:
docker build -t mycontainer ./src
Creates Container based off Dockerfile named mycontainer, 
that gets its files from the ./src directory

The terminal will say, where it stored your Container / Image.
It should look something like:
 => => naming to docker.io/library/<container_name>			0.0s
<container_name>: The name chosen in the step above

Running a Container: ----------------------------------------------------------

General Description:
This step is similar to executing a compiled program.
In the previous steps we have created a Container.
Now we will be running this Container,
which will be performing the CMD specified in the Dockerfile

Run the following command:
docker run <path_to_image>
<path_to_image> will be the path, where your image was stored.
(See previous step to know where it was stored)

This will execute the command specified in your Dockerfile,
in the directory specified in WORKDIR

General Docker Commands: ----------------------------------------------------------

Show all currently running CONTAINERS
docker ps

Show all (including stopped) CONTAINERS
docker ps -a

Build Image from Dockerfile and CONTAINER from Image
docker build -t <image_name> <directory>
<image_name>: What to call the image that will be created
<directory>: Directory, where to start reading files from for Dockerfile
(More info higher)

You can also specify a <name> instead of a <container_id>
You can set the name by adding --name <name> into the run command

Docker run
docker run -d [--name <name>] [-p <host_port>:<container_port>] <path>
<name>: name for the Container to reference by (used in stop and rm)
<host_port>: Port to run the Container proxy on, redirects
<container_port: Port that the Container proxy sends to
<path>: Location that the Image was stored


Stop Docker
docker stop <container_id>:
<container_id>: alphanumeric id for a specific container 
				(use "docker ps" to find)

Delete Container
docker rm <container_id>:
<container_id>: alphanumeric id for a specific container 
				(use "docker ps" to find)

Show all images
docker images

Delete Image
docker rmi <image_name>
<image_name>: Name of the image (use "docker image")

