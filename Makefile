# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Variables and Definitions													  |
# /////////////////////////////////////////////////////////////////////////////

# Colors for echo
PURPLE				= \033[1;35m	# Purple color
BROWN				= \033[0;33m	# Brown color
GREEN				= \033[0;32m	# Green color
RED					= \033[0;31m	# Red color
NC					= \033[0m		# No color

# File structures
# CHANGE THIS PATH    ↓       ↓        ↓
VOLUME_DIR          = /home/sikunne/data
MDB_VOL				= $(VOLUME_DIR)/mariadb
WP_VOL				= $(VOLUME_DIR)/wordpress
HTML_VOL			= $(VOLUME_DIR)/html
VOLUMES				= $(MDB_VOL) $(WP_VOL) $(HTML_VOL)
SECRET_DIR_BACKUP	= ./secrets/
SECRET_DIR_NGINX	= ./srcs/requirements/nginx/tools/ssl/
NGINX_SECRETS		= $(SECRET_DIR_NGINX)server.key \
					  $(SECRET_DIR_NGINX)server.crt
SECRET_DIR_ENV		= ./srcs/
ENV_SECRETS			= $(SECRET_DIR_ENV).env
SECRETS				= $(NGINX_SECRETS) $(ENV_SECRETS)
COMPOSE_PATH_FLAGS	= -f ./srcs/docker-compose.yml #--progress=plain
ENV_FILe			= 

# Shortcuts
DOCKER =				docker compose $(COMPOSE_PATH_FLAGS)



# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Rules for creating required files											  |
# /////////////////////////////////////////////////////////////////////////////

# Get Nginx secret files from Backup directory
$(SECRET_DIR_NGINX)%: $(SECRET_DIR_BACKUP)%
	@echo "$(PURPLE)Inception: $(GREEN)Copying $@ to @<$(NC)"
	cp $< $@

# Get env secret files from Backup directory
$(SECRET_DIR_ENV)%: $(SECRET_DIR_BACKUP)%
	@echo "$(PURPLE)Inception: $(GREEN)Copying $@ to @<$(NC)"
	cp $< $@

# Create Volume files
$(VOLUME_DIR)%:
	@echo "$(PURPLE)Inception: $(GREEN)Creating Volume folder $@$(NC)"
	mkdir -p $@



# \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
# Commands for compiling, running and cleaning the project					  |
# /////////////////////////////////////////////////////////////////////////////

# Composes Dockers, if no Images exist
all: $(SECRETS) $(VOLUMES)
# Has to check individually somehow
# CURRENTLY BROKEN
# 	@if docker images --format table | grep -q nginx; then \
# 		echo "$(PURPLE)Inception: $(BROWN)Nothing to make, all containers exist$(NC)";\
# 	else \
# 		make build ;\
# 	fi
	make build

# Builds all Images
build: $(SECRETS) $(VOLUMES)
	@$(DOCKER) build

# Launches all Containers as background processes
run: $(SECRETS) $(VOLUMES)
	@$(DOCKER) up -d
	@echo "$(PURPLE)Inception: $(GREEN)Started all Containers$(NC)"
	@echo "$(PURPLE)Inception: $(GREEN)Go visit https://sikunne.42.fr:443/ to view the page$(NC)"

# Show all currently running Inception Containers
show: $(SECRETS)
	@echo "$(PURPLE)Inception: $(GREEN)Listing all running services:$(NC)"
	@$(DOCKER) ps


# Builds without caching
rebuild: $(SECRETS) $(VOLUMES)
	@$(DOCKER) build --no-cache


# Stops all services, if any are running
stop: $(SECRETS)
	@$(DOCKER) stop
	@echo "$(PURPLE)Inception: $(GREEN)Stopped Containers$(NC)"


# Removes Containers, stopping any running ones
clean: stop $(SECRETS)
	$(DOCKER) rm --force --stop
	@echo "$(PURPLE)Inception: $(GREEN)Deleted Containers$(NC)"


# Deletes Images, stopping and deleting running Containers
fclean: clean $(SECRETS)
	docker compose $(COMPOSE_PATH_FLAGS) down --rmi all
	rm -rf $(VOLUMES)


# Rebuild the Containers
re: fclean build


# Rebuild and run the Containers
rerun: re run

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
	@echo "$(BROWN)    make re  	: $(NC)Force Cleans and then builds again"
	@echo "$(BROWN)    make rerun  	: $(NC)Force Cleans, Builds and runs"
	@echo -n "$(NC)"

# For messages, write
# echo "$(PURPLE)Inception: $(...)...$(NC)"
# Purple = 	Inceptions name only!
# Green = 	positive feedback
# Brown =	Neutral feedback
# Red = 	negative feedback

.PHONY: all show run build rebuild stop clean fclean re rerun help