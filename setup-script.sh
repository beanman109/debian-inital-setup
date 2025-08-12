#!/bin/bash

set -e

echo "=== Debian Initial Setup Script ==="

if [[ $EUID -ne 0 ]]; then
  echo "Please run this script as root"
  exit 1
fi

# Default values
INSTALL_DOCKER=""
INSTALL_NODE=""

# Parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    --docker)
      INSTALL_DOCKER="y"
      shift
      ;;
    --node)
      INSTALL_NODE="y"
      shift
      ;;
    *)
      shift
      ;;
  esac
done

# Prompt if not set by arguments
if [[ -z "$INSTALL_DOCKER" ]]; then
  if [ -t 0 ]; then
    read -rp "Install Docker? (y/n): " INSTALL_DOCKER
  else
    INSTALL_DOCKER="n"
  fi
fi
if [[ -z "$INSTALL_NODE" ]]; then
  if [ -t 0 ]; then
    read -rp "Install Node.js and npm? (y/n): " INSTALL_NODE
  else
    INSTALL_NODE="n"
  fi
fi

echo "Updating package lists..."
apt-get update

echo "Installing curl and chrony..."
apt-get install -y curl chrony

echo "Enabling and starting chrony..."
systemctl enable chrony
systemctl start chrony

if [[ "$INSTALL_DOCKER" =~ ^[Yy]$ ]]; then
  echo "Installing Docker..."
  curl -fsSL https://get.docker.com -o get-docker.sh
  sh get-docker.sh
  rm get-docker.sh
  echo "Docker installation complete."

  echo "Installing docker-compose from Debian repository..."
  apt-get install -y docker-compose
  echo "docker-compose installation complete."
else
  echo "Skipping Docker and docker-compose installation."
fi

if [[ "$INSTALL_NODE" =~ ^[Yy]$ ]]; then
  echo "Installing Node.js and npm..."
  apt-get install -y nodejs npm
  echo "Node.js and npm installation complete."
else
  echo "Skipping Node.js and npm installation."
fi

echo "=== Setup Complete! ==="
