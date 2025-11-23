#!/bin/bash

# Script to run Java application in Docker container

echo "=========================================="
echo "Running Java App in Docker Container"
echo "=========================================="

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker first."
    exit 1
fi

# Build and run Java app in Docker
echo ""
echo "Building and starting Java application in Docker..."
docker-compose -f docker-compose.java.yml up --build

echo ""
echo "Java application finished."
echo "Stopping containers..."
docker-compose -f docker-compose.java.yml down

