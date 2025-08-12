#!/bin/bash

set -e

echo "=== Debian Initial Setup Script ==="

# Ensure script is run as root
if [[ $EUID -ne 0 ]]; then
  echo "Please run this script as root"
  exit 1
fi

# Prompt user for installation choices (read from terminal)
echo "Select which components to install:"
read -rp "Install Docker? (y/n): " install_docker < /dev/tty
read -rp "Install Node.js and npm? (y/n): " install_node < /dev/tty

echo "Updating package lists..."
apt-get update

echo "Installing curl and chrony..."
apt-get install -y curl chrony

echo "Enabling and starting chrony..."
systemctl enable chrony
systemctl start chrony

# Install Docker if chosen
if [[ "$install_docker" =~ ^[Yy]$ ]]; then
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

# Install Node.js and npm if chosen
if [[ "$install_node" =~ ^[Yy]$ ]]; then
  echo "Installing Node.js and npm..."
  apt-get install -y nodejs npm
  echo "Node.js and npm installation complete."
else
  echo "Skipping Node.js and npm installation."
fi

echo "=== Setup Complete! ==="
