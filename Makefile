NAME =					abc.txt
COMPOSE_PATH_FLAGS =	-f ./srcs/docker-compose.yml #--progress=plain

PURPLE =				\033[1;35m # Green color
BROWN =					\033[0;33m # Green color
GREEN =					\033[0;32m # Green color
RED =					\033[0;31m # Green color
NC =					\033[0m # No color

SECRET_DIR_BACKUP =		./secrets/

SECRET_DIR_NGINX =		./srcs/requirements/nginx/tools/ssl/
NGINX_SECRETS = 		$(SECRET_DIR_NGINX)server.key \
						$(SECRET_DIR_NGINX)server.crt

SECRET_DIR_ENV =		./srcs/
ENV_SECRETS =			$(SECRET_DIR_ENV).env

SECRETS = $(NGINX_SECRETS) $(ENV_SECRETS)

# Get Nginx secret files from Backup directory
$(SECRET_DIR_NGINX)%: $(SECRET_DIR_BACKUP)%
	cp $< $@

# Get env secret files from Backup directory
$(SECRET_DIR_ENV)%: $(SECRET_DIR_BACKUP)%
	cp $< $@

# Composes Dockers, if no Images exist
all: $(SECRETS)
# Has to check individually somehow
# CURRENTLY BROKEN
# 	@if docker images --format table | grep -q nginx; then \
# 		echo "$(PURPLE)Inception: $(BROWN)Nothing to make, all containers exist$(NC)";\
# 	else \
# 		make build ;\
# 	fi
	make build

# Builds all Images
build: $(SECRETS)
	docker compose $(COMPOSE_PATH_FLAGS) build

# Launches all Containers as background processes
run: $(SECRETS)
	docker compose $(COMPOSE_PATH_FLAGS) up -d
	@echo "$(PURPLE)Inception: $(GREEN)Started all Containers$(NC)"
	@echo "$(PURPLE)Inception: $(GREEN)Go visit https://sikunne.42.fr:443/ to view the page$(NC)"

# Show all currently running Inception Containers
show: $(SECRETS)
	@docker ps | grep inception | awk '{print $$NF}'


# Builds without caching
rebuild: $(SECRETS)
	docker compose $(COMPOSE_PATH_FLAGS) build --no-cache


# Stops all services, if any are running
stop: $(SECRETS)
	@if docker ps | grep -q inception; then \
		docker compose $(COMPOSE_PATH_FLAGS) stop ;\
		echo "$(PURPLE)Inception: $(GREEN)Stopped all Containers$(NC)";\
	fi


# Removes Containers, stopping any running ones
clean: stop $(SECRETS)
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
fclean: clean $(SECRETS)
	docker compose $(COMPOSE_PATH_FLAGS) down --rmi all
	docker volume rm inception_mariadb_vol
	docker volume rm inception_wordpress_vol


# Displays helpfull info
help:
	@echo "$(PURPLE)Inception:$(NC)"
	@echo "$(BROWN)    make         : $(NC)Build Images by running the docker-compose.yml"
	@echo "$(BROWN)    make build   : $(NC)Same as 'make'"
	@echo "$(BROWN)    make show    : $(NC)To display all the Containers currently running"
	@echo "$(BROWN)    make rebuild : $(NC)Build Images without caching (slow)"
	@echo "$(BROWN)    make stop    : $(NC)Stops all Containers"
	@echo "$(BROWN)    make clean   : $(NC)Stops and deletes all Containers"
	@echo "$(BROWN)    make fclean  : $(NC)Stops and deletes all Containers, Images and Volumes"
	@echo -n "$(NC)"

# For messages, write
# echo "$(PURPLE)Inception: $(...)...$(NC)"
# Purple = 	Inceptions name only!
# Green = 	postiive feedback
# Brown =	Neutral feedback
# Red = 	negative feedback

.PHONY: all show run build rebuild stop clean fclean help