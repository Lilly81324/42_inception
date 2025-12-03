Running "docker build -t whatever whatever -p bla bla bla"
takes waaay too long, and is not really helpfull,
because now we just have many different Containers,
that can only communicate with great difficulty, 
and leaves them open to outside influence.

Usefull links:
https://docs.docker.com/reference/compose-file
Documentation on how to use docker compose.
My guide below will only include the bare minimum needed for Inception.

This is where docker-compose comes in.
You configure it by writing a yml file,
which is then used by the "docker compose" command,
to automatically create all the Dockers you want,
with you only having to specify data one time.

Read the following instructions,
while taking a look at the docker-compose.yml text file,
in this folder.

First, start off by creating a file called:
docker-compose.yml

This will be using key: value pairs
Some of the values can be lists:
key:
 - value1
 - value2

Some others may be more key: value pairs:
key:
    value:
        key2: value2
        key3:
         - value3
         - value4

You will understand this better, once we start giving some names.

First of all, for the highest level of keys,
there are 4 different ones we can specify:
name, services, volumes and networks

So, lets start our Docker Network by giving it a name.
Start by writing:
name: docker-net
You can choose any name for the value.

Now, we can specify volumes like:
volumes:
  volume-name:
Here, volume-name will be the name, 
that you can reference your volume by, when we start talking about services.

We can do the same thing for our networks:
networks:
  network-name:
This means that all the services, 
that will end up using "network-name", will be using the same network.
This is what makes it, so our Dockers can eeasily and securely talk,
while being unable to be interacted with from the outside.
(With the exception of ports we specifically expose)

Now, onto the meat of this whole project.
Write 
services:
into your docker-compose file.
This is the key, which is going to hold all the values,
which will be our different Containers.
The next blocks that you will write, will be the services.
They should all be indented (starting with 2 spaces) for readability.
Here, you will write all the names, that your Containers will be.
So lets start with the first Container, that you will likely start with.
Write:
  nginx:
below your services.
This is going to hold all the information for how to build this Docker.
You should start by choosing a name for the image that will be create like:
    image: nginx:1.0
And a name for the Container, which you will be calling quite often from now on.
    container_name: inception-nginx
You can choose theese names freely, but I recommend this convention.

Next up, lets tell the docker compose, 
where to find the Dockerfile and files for this Container like:
    build: ./requirements/nginx/
Where you obviously replace that path with wherever you have your Dockerfile.

For most services, we want them in the same network, so we add:
    networks:
    - inception_net
To our service.
This allows it to freely communicate with the other Containers,
by putting them all in the same network.

You will also need port-mapping, when creating the nginx.
The details of this will be explained later,
but just know, that you are setting up a way,
to interact with your Containers from your host machine.
If you write:
    ports: 
    - "88:1234"
Then the Docker Compose will set up a route,
which sends Requests to localhost:88 to your Docker Container, 
that has this written down, and send it to port 1234 there.
The first port is, what you will be writing in your browser.
The second port should be the one, that your nginx will be listening on.
I recommend keeping them the same, 
cause moving through pages is funky with different ports.

You could also specify certain enviroment variables to set up,
when running your Container.
Theese will only be accessible during the runtime of the Container.
(So anything that runs with CMD, not RUN)
    environment:
      DOCKER_NAME:  bli-bla-blub
      ADDRESS:      308_Negra_Arroyo_Lane_Albuquerque_New Mexico
Theese are great for transmitting information into your Container.

You can also use variable substitution, 
through the use of a .env file.
We will get more into this later, when its actually usefull.

But the gist of it is this:
Any file called .env in the folder of your docker-compose.yml,
will be included, by taking its variables, 
and having them available in your docker-compose.
So you can write a
SECRET_PORT=1234
in your .env, and then use it in your docker compose like this:
    ports: 
    - "${SECRET_PORT}:${SECRET_PORT}"
Gets used as:
    ports: 
    - "1234:1234"

Later on, we can use those three features,
variable inclusion, substitution and enviroment variables,
to get passwords into your Containers securely, 
without publicly uploading them to your git repo.

You can also use volumes inside Containers like this:
    volumes:
      - volume_name:/var/lib/mysql
Where the volume_name is the name we gave our volume before.
And the rest after the colon is the path, we want to use as volume.
If I understand correctly, theese folders are kept the same,
even if your Container should be deleted.
Meaning, you can use them, to store information, like databases,
or data that might change, and should stay changed.


COMMANDS: ---------------------------------------------------------------------

Usefull Links:
https://docs.docker.com/reference/cli/docker/compose/
Documentation of docker compose Command

In the Folder containing your docker-compose.yml,
you can run theese commands to:

Usefull flags for all of theese:
-f <path>
Execute this command in the specified path

CREATE your Docker Images:
docker compose build
--progress=plain
Print the output of the commands your Dockerfiles RUN
--no-cache
Avoid using caches during building

RUN your Dockers from their Images:
docker compose up
-d 
(HIGHLY RECOMMENDED)
Run the Dockers as background process.

STOP all Containers in docker-compose:
docker compose down
--rmi all
Deletes all Images of the used services

LIST running Containers:
docker ps
-a
List all (so inactive and previous as well)

LIST Volumes:
docker volumes ls

DELETE Volume:
docker volume rm <name>


Typical workflow:

docker compose build
docker compose up
docker compose down --rmi all
docker volumes rm