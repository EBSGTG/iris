#!/bin/bash

# Script to start MongoDB and run Java application

echo "=========================================="
echo "MongoDB University Management System"
echo "=========================================="

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker first."
    exit 1
fi

# Start MongoDB container
echo ""
echo "Starting MongoDB container..."
docker-compose up -d mongodb

# Wait for MongoDB to be ready
echo ""
echo "Waiting for MongoDB to be ready..."
sleep 5

# Check if MongoDB is healthy
max_attempts=30
attempt=0
while [ $attempt -lt $max_attempts ]; do
    if docker exec mongodb-university mongosh --eval "db.runCommand('ping')" --quiet > /dev/null 2>&1; then
        echo "MongoDB is ready!"
        break
    fi
    attempt=$((attempt + 1))
    echo "Waiting for MongoDB... ($attempt/$max_attempts)"
    sleep 2
done

if [ $attempt -eq $max_attempts ]; then
    echo "Error: MongoDB failed to start"
    exit 1
fi

# Check if data exists, if not run setup
echo ""
echo "Checking if database is initialized..."
doc_count=$(docker exec mongodb-university mongosh university --eval "db.faculties.countDocuments()" --quiet 2>/dev/null | tr -d '\r\n')

if [ "$doc_count" = "0" ] || [ -z "$doc_count" ]; then
    echo "Database is empty. Running setup script..."
    cat setup-with-auth.js | docker exec -i mongodb-university mongosh -u admin -p admin123 --authenticationDatabase admin
else
    echo "Database already contains data ($doc_count faculties found)"
fi

# Run Java application
echo ""
echo "=========================================="
echo "Running Java Application"
echo "=========================================="
echo ""

# Set MongoDB connection string for Java app
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"

# Run with Maven
if command -v mvn &> /dev/null; then
    mvn clean compile exec:java
else
    echo "Error: Maven is not installed. Please install Maven first."
    echo "Or run: docker-compose -f docker-compose.full.yml up"
    exit 1
fi

