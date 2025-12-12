#!/bin/bash

# Install tools for Makefile, and the rest needed below
sudo apt install --yes make curl coreutils

# This is taken straight from https://docs.docker.com/engine/install/debian/

# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# Actually install Docker
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Give execution permissions to the shellscripts in this repo
chmod +x ./startup.sh
chmod +x ./srcs/requirements/bonus/html/tools/run.sh
chmod +x ./srcs/requirements/mariadb/tools/run.sh
chmod +x ./srcs/requirements/wordpress/tools/run.sh

sudo apt update ;
sudo apt install --yes make git curl coreutils ca-certificates ;
sudo install -m 0755 -d /etc/apt/keyrings ;
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc ;
sudo chmod a+r /etc/apt/keyrings/docker.asc ;
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update ;
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin ;
