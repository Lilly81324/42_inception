NAME=abc.txt
COMPOSE_PATH_FLAGS = -f ./srcs/docker-compose.yml #--progress=plain
PURPLE = \033[1;35m # Green color
BROWN = \033[0;33m # Green color
GREEN = \033[0;32m # Green color
RED = \033[0;31m # Green color
NC = \033[0m # No color
SECRET_DIR_BACKUP = ./secrets/
SECRET_DIR_NGINX = ./srcs/requirements/nginx/tools/ssl/
SECRETS = $(SECRET_DIR_NGINX)server.key $(SECRET_DIR_NGINX)server.crt

# For messages, write
# echo "$(PURPLE)Inception: $(...)...$(NC)"
# Purple = 	Inceptions name only!
# Green = 	postiive feedback
# Brown =	Neutral feedback
# Red = 	negative feedback

# Get Nginx secret files from Backup directory
$(SECRET_DIR_NGINX)%: $(SECRET_DIR_BACKUP)%
	cat $< > $@

# Composes Dockers, if no Images exist
all: $(SECRETS)
# Has to check individually somehow
# CURRENTLY BROKEN
	@if docker images --format table | grep -q nginx; then \
		echo "$(PURPLE)Inception: $(BROWN)Nothing to make, all containers exist$(NC)";\
	else \
		make build ;\
	fi

# Show all currently running Inception Containers
show:
	@docker ps | grep inception | awk '{print $$NF}'

# Launches all Containers as background processes
run:
	docker compose $(COMPOSE_PATH_FLAGS) up -d
	@echo "$(PURPLE)Inception: $(GREEN)Started all Containers$(NC)"

# Builds all Images
build:
	docker compose $(COMPOSE_PATH_FLAGS) build


# Builds without caching
rebuild:
	docker compose $(COMPOSE_PATH_FLAGS) build --no-cache


# Stops all services, if any are running
stop:
	@if docker ps | grep -q inception; then \
		docker compose $(COMPOSE_PATH_FLAGS) stop ;\
		echo "$(PURPLE)Inception: $(GREEN)Stopped all Containers$(NC)";\
	fi


# Removes Containers, stopping any running ones
clean: stop
	@if docker ps -a | grep -q inception-nginx; then \
		docker rm inception-nginx ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted NGINX Container$(NC)";\
	fi
	@if docker ps -a | grep -q inception-mariadb; then \
		docker rm inception-mariadb ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted MariaDB Container$(NC)";\
	fi
	@if docker ps -a | grep -q inception-wordpress; then \
		docker rm inception-wordpress ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted WordPress Container$(NC)";\
	fi


# Deletes Images, stopping and deleting running Containers
fclean: clean
	@if docker images --format table | grep -q nginx; then \
		docker rmi -f nginx ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted NGINX Image$(NC)";\
	fi
	@if docker images --format table | grep -q mariadb; then \
		docker rmi -f mariadb ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted MariaDB Image$(NC)";\
	fi
	@if docker images --format table | grep -q wordpress; then \
		docker rmi -f wordpress ;\
		echo "$(PURPLE)Inception: $(GREEN)Deleted WordPress Image$(NC)";\
	fi

# Displays helpfull info
# safe
help:
	@echo "$(PURPLE)Inception:"
	@echo "$(BROWN)    make all : Set up Dockers and Containers by running the docker-compose.yml"
	@echo "$(BROWN)    make run : To run the Containers that were created"
	@echo -n "$(NC)"
	