#!/bin/bash

# Persona 5 Website Deployment Script for Ubuntu VPS
# This script sets up the entire application on an Ubuntu VPS

set -e

echo "================================"
echo "Persona 5 Website Setup Script"
echo "================================"

# Check if running as root for Docker installation
if [ "$1" == "--setup-docker" ]; then
    echo "Installing Docker and Docker Compose..."
    
    # Update system
    sudo apt update && sudo apt upgrade -y
    
    # Install Docker
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    
    # Install Docker Compose
    sudo apt install docker-compose -y
    
    # Add current user to docker group
    sudo usermod -aG docker $USER
    echo "Docker installed successfully!"
    echo "Please log out and log back in, or run: newgrp docker"
    exit 0
fi

# Check if running as root for Nginx setup
if [ "$1" == "--setup-nginx" ]; then
    echo "Setting up Nginx..."
    
    # Update system
    sudo apt update && sudo apt upgrade -y
    
    # Install Nginx and Node.js
    sudo apt install nginx nodejs npm -y
    
    # Create web directory
    sudo mkdir -p /var/www/persona5
    
    echo "Nginx installation complete!"
    echo "Next steps:"
    echo "1. Build the project: npm run build"
    echo "2. Copy files: sudo cp -r dist/* /var/www/persona5/"
    echo "3. Copy Nginx config: sudo cp nginx.conf /etc/nginx/sites-available/persona5"
    echo "4. Enable site: sudo ln -s /etc/nginx/sites-available/persona5 /etc/nginx/sites-enabled/"
    echo "5. Test Nginx: sudo nginx -t"
    echo "6. Restart Nginx: sudo systemctl restart nginx"
    exit 0
fi

# Default: Build and prepare for deployment
echo "Building the project..."
npm install
npm run build

echo ""
echo "================================"
echo "Build Complete!"
echo "================================"
echo ""
echo "Deployment Options:"
echo ""
echo "Option 1 - Docker (Recommended):"
echo "  docker-compose up -d"
echo ""
echo "Option 2 - Manual Setup:"
echo "  sudo cp -r dist/* /var/www/persona5/"
echo "  sudo chown -R www-data:www-data /var/www/persona5"
echo "  sudo systemctl restart nginx"
echo ""
echo "Use './deploy.sh --setup-docker' to install Docker"
echo "Use './deploy.sh --setup-nginx' to install Nginx"
