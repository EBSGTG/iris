# 🚀 Швидкий старт

## Варіант 1: Все в Docker (рекомендовано)

**Windows:**
```cmd
cd mongodb
run-java-docker.bat
```

**Linux/Mac:**
```bash
cd mongodb
chmod +x run-java-docker.sh
./run-java-docker.sh
```

## Варіант 2: MongoDB в Docker, Java локально

**Windows:**
```cmd
cd mongodb
start.bat
```

**Linux/Mac:**
```bash
cd mongodb
chmod +x start.sh
./start.sh
```

## Або вручну

### 1. Запустити MongoDB

```bash
cd mongodb
docker-compose up -d mongodb
```

### 2. Запустити Java програму

```bash
# Windows (CMD)
set MONGODB_URI=mongodb://admin:admin123@localhost:27017/university?authSource=admin
mvn clean compile exec:java

# Windows (PowerShell)
$env:MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java

# Linux/Mac
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

## Перевірка

```bash
# Перевірити, що MongoDB працює
docker ps | grep mongodb

# Підключитися до MongoDB
docker exec -it mongodb-university mongosh
```

В MongoDB shell:
```javascript
use university;
db.faculties.countDocuments();
```

## Зупинка

```bash
docker-compose stop mongodb
```

## Видалення (з даними)

```bash
docker-compose down -v
```

