# 🚀 Як запустити Java програму

## 📍 Де запускати команди?

Всі команди запускаються в **терміналі/командному рядку** в директорії проекту.

### Крок 1: Відкрити термінал

**Windows:**
- Натисніть `Win + R`
- Введіть `cmd` або `powershell`
- Натисніть Enter

**Linux/Mac:**
- Відкрийте Terminal

### Крок 2: Перейти в директорію проекту

```bash
# Якщо ви в кореневій директорії iris
cd mongodb

# Або якщо потрібно повний шлях
cd C:\Users\Admin\iris\mongodb
```

### Крок 3: Перевірити, що ви в правильній директорії

```bash
# Windows
dir

# Linux/Mac
ls
```

Ви повинні побачити файли:
- `pom.xml`
- `setup.js`
- `docker-compose.yml`
- `src/` (папка)

---

## 🎯 Варіанти запуску

### Варіант 0: Запуск Java в Docker контейнері (Найпростіше!)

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

**Або вручну:**
```bash
cd mongodb
docker-compose -f docker-compose.java.yml up --build
```

Це автоматично:
- Запустить MongoDB
- Збереже дані
- Запустить Java програму в контейнері
- Покаже всі результати

### Варіант 1: Використати готовий скрипт (локально)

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

Скрипт автоматично:
1. Запустить MongoDB
2. Перевірить готовність
3. Ініціалізує базу даних (якщо потрібно)
4. Запустить Java програму

---

### Варіант 2: Запустити вручну

#### Крок 1: Запустити MongoDB

```bash
cd mongodb
docker-compose up -d mongodb
```

#### Крок 2: Встановити змінну середовища

**Windows (CMD):**
```cmd
set MONGODB_URI=mongodb://admin:admin123@localhost:27017/university?authSource=admin
```

**Windows (PowerShell):**
```powershell
$env:MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
```

**Linux/Mac:**
```bash
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
```

#### Крок 3: Запустити Java програму

```bash
mvn clean compile exec:java
```

---

## 📋 Повний приклад для Windows (CMD)

```cmd
C:\Users\Admin\iris> cd mongodb

C:\Users\Admin\iris\mongodb> docker-compose up -d mongodb

C:\Users\Admin\iris\mongodb> set MONGODB_URI=mongodb://admin:admin123@localhost:27017/university?authSource=admin

C:\Users\Admin\iris\mongodb> mvn clean compile exec:java
```

---

## 📋 Повний приклад для Windows (PowerShell)

```powershell
PS C:\Users\Admin\iris> cd mongodb

PS C:\Users\Admin\iris\mongodb> docker-compose up -d mongodb

PS C:\Users\Admin\iris\mongodb> $env:MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"

PS C:\Users\Admin\iris\mongodb> mvn clean compile exec:java
```

---

## 📋 Повний приклад для Linux/Mac

```bash
user@computer:~/iris$ cd mongodb

user@computer:~/iris/mongodb$ docker-compose up -d mongodb

user@computer:~/iris/mongodb$ export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"

user@computer:~/iris/mongodb$ mvn clean compile exec:java
```

---

## ⚠️ Важливо!

1. **Завжди запускайте з директорії `mongodb`**
   - Там знаходиться `pom.xml`
   - Там знаходиться `src/` з Java кодом

2. **MongoDB повинен бути запущений**
   - Перевірте: `docker ps | grep mongodb`
   - Якщо не запущений: `docker-compose up -d mongodb`

3. **Maven повинен бути встановлений**
   - Перевірте: `mvn --version`
   - Якщо не встановлений, встановіть Maven

4. **Java повинна бути встановлена**
   - Перевірте: `java -version`
   - Потрібна Java 11+

---

## 🔍 Перевірка перед запуском

```bash
# 1. Перевірити директорію
pwd  # Linux/Mac
cd   # Windows

# Має показати: .../iris/mongodb

# 2. Перевірити файли
ls   # Linux/Mac
dir  # Windows

# Має бути pom.xml, src/, docker-compose.yml

# 3. Перевірити MongoDB
docker ps | grep mongodb

# Має показати запущений контейнер

# 4. Перевірити Maven
mvn --version

# Має показати версію Maven

# 5. Перевірити Java
java -version

# Має показати версію Java 11+
```

---

## 🐛 Якщо щось не працює

### Помилка: "mvn: command not found"
**Рішення:** Встановіть Maven або використайте `start.bat`/`start.sh`

### Помилка: "Cannot connect to MongoDB"
**Рішення:** 
```bash
docker-compose up -d mongodb
# Зачекайте 5-10 секунд
```

### Помилка: "pom.xml not found"
**Рішення:** Переконайтеся, що ви в директорії `mongodb`:
```bash
cd mongodb
```

### Помилка: "Authentication failed"
**Рішення:** Перевірте змінну середовища:
```bash
# Windows (CMD)
echo %MONGODB_URI%

# Windows (PowerShell)
echo $env:MONGODB_URI

# Linux/Mac
echo $MONGODB_URI
```

---

## ✅ Успішний запуск

Якщо все працює, ви побачите:

```
Connected to MongoDB database: university
Using database: university

========================================
PRINTING ALL DOCUMENTS IN ALL COLLECTIONS
========================================
...
```

Програма автоматично:
1. Виведе всі документи
2. Виконає key-value запити
3. Виконає aggregation
4. Закриє з'єднання

---

**Готово! 🎉**

