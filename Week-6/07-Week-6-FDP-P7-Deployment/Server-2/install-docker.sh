#!/bin/bash

set -e  # Exit on error

sudo snap install docker

echo "Docker has been installed using Snap 😁😁😁"


sleep 10

sudo bash -c 'cat > /var/snap/docker/current/config/daemon.json <<EOF
{
  "insecure-registries" : ["https://docker.arvancloud.ir"],
  "registry-mirrors": ["https://docker.arvancloud.ir"]
}
EOF'

echo "Some configs added 😁😁😁"

sudo snap restart docker

echo "Docker engine restarted 😁😁😁"


sleep 15

sudo docker run hello-world

echo "Docker is ready! 🐳🎉"

sudo chmod 600 acme/acme.json

echo "permission for acme.json changed 😎"

sudo docker network create traefik

echo "traefik network has been created 🚀"