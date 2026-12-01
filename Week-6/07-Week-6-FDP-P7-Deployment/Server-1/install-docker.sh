#!/bin/bash

set -e  # Exit on error

sudo snap install docker

echo "Docker has been installed using Snap 😁😁😁"

# Wait for Docker to initialize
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

# Wait for Docker to restart properly
sleep 15

sudo docker run hello-world

echo "Docker is ready! 🐳🎉"

