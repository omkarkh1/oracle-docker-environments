#!/bin/bash

# Exit on error
set -e

# Build and start the Docker containers
echo "Building and starting the Oracle database container..."
sudo docker compose up -d --build

echo "Environment setup complete."