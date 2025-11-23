# Dockerfile for MongoDB University Java Application
FROM maven:3.9-eclipse-temurin-11

WORKDIR /app

# Copy project files
COPY pom.xml .
COPY src ./src

# Build and run (will be overridden by docker-compose command)
CMD ["mvn", "clean", "compile", "exec:java"]

