@echo off
REM Script to start MongoDB and run Java application on Windows

echo ==========================================
echo MongoDB University Management System
echo ==========================================

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo Error: Docker is not running. Please start Docker first.
    exit /b 1
)

REM Start MongoDB container
echo.
echo Starting MongoDB container...
docker-compose up -d mongodb

REM Wait for MongoDB to be ready
echo.
echo Waiting for MongoDB to be ready...
timeout /t 5 /nobreak >nul

REM Check if MongoDB is healthy
set max_attempts=30
set attempt=0

:wait_loop
if %attempt% geq %max_attempts% (
    echo Error: MongoDB failed to start
    exit /b 1
)

docker exec mongodb-university mongosh --eval "db.runCommand('ping')" --quiet >nul 2>&1
if errorlevel 1 (
    set /a attempt+=1
    echo Waiting for MongoDB... (%attempt%/%max_attempts%)
    timeout /t 2 /nobreak >nul
    goto wait_loop
)

echo MongoDB is ready!

REM Check if data exists
echo.
echo Checking if database is initialized...
docker exec mongodb-university mongosh university --eval "db.faculties.countDocuments()" --quiet > temp_count.txt 2>nul
set /p doc_count=<temp_count.txt
del temp_count.txt

if "%doc_count%"=="0" (
    echo Database is empty. Running setup script...
    type setup-with-auth.js | docker exec -i mongodb-university mongosh -u admin -p admin123 --authenticationDatabase admin
) else (
    echo Database already contains data (%doc_count% faculties found)
)

REM Run Java application
echo.
echo ==========================================
echo Running Java Application
echo ==========================================
echo.

REM Set MongoDB connection string
set MONGODB_URI=mongodb://admin:admin123@localhost:27017/university?authSource=admin

REM Run with Maven
where mvn >nul 2>&1
if errorlevel 1 (
    echo Error: Maven is not installed. Please install Maven first.
    echo Or run: docker-compose -f docker-compose.full.yml up
    exit /b 1
)

mvn clean compile exec:java

