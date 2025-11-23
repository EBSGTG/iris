@echo off
REM Script to run Java application in Docker container

echo ==========================================
echo Running Java App in Docker Container
echo ==========================================

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo Error: Docker is not running. Please start Docker first.
    exit /b 1
)

REM Build and run Java app in Docker
echo.
echo Building and starting Java application in Docker...
docker-compose -f docker-compose.java.yml up --build

REM Keep container running to see output
echo.
echo Java application finished.
echo Press any key to stop containers...
pause >nul

REM Stop containers
docker-compose -f docker-compose.java.yml down

