#!/bin/bash

set -e

echo "=== Debian Initial Setup Script ==="

# Ensure script is run as root
if [[ $EUID -ne 0 ]]; then
  echo "Please run this script as root (use sudo)"
  exit 1
fi

echo "Updating package lists..."
apt-get update

echo "Installing curl and chrony..."
apt-get install -y curl chrony

echo "Enabling and starting chrony..."
systemctl enable chrony
systemctl start chrony

# Offer Docker installation
read -p "Do you want to install Docker? (y/n): " install_docker
if [[ "$install_docker" =~ ^[Yy]$ ]]; then
  echo "Installing Docker..."
  curl -fsSL https://get.docker.com -o get-docker.sh
  sh get-docker.sh
  rm get-docker.sh
  echo "Docker installation complete."
fi

# Offer Node.js and npm installation
read -p "Do you want to install Node.js and npm from Debian repo? (y/n): " install_node
if [[ "$install_node" =~ ^[Yy]$ ]]; then
  echo "Installing Node.js and npm..."
  apt-get install -y nodejs npm
  echo "Node.js and npm installation complete."
fi

echo "=== Setup Complete! ==="
