# ✅ Чеклист для захисту лабораторної роботи

## Швидка перевірка перед демонстрацією

### 1. Запуск MongoDB
```bash
cd mongodb
docker-compose up -d mongodb
```
- [ ] MongoDB контейнер запущено
- [ ] Порт 27017 доступний

### 2. Перевірка бази даних
```bash
docker exec -it mongodb-university mongosh
use university;
show collections;
```
- [ ] База `university` існує
- [ ] 5 колекцій: faculties, professors, groups, students, courses

### 3. Перевірка кількості документів
```javascript
db.faculties.countDocuments();    // >= 4
db.professors.countDocuments();    // >= 4
db.groups.countDocuments();       // >= 4
db.students.countDocuments();     // >= 4
db.courses.countDocuments();      // >= 4
```
- [ ] Кожна колекція має >= 4 документів

### 4. Перевірка Embedded Model
```javascript
// Phone embedded
db.students.findOne({}, {name: 1, phone: 1});
db.professors.findOne({}, {name: 1, phone: 1});

// Departments embedded
db.faculties.findOne({_id: 1}, {name: 1, departments: 1});
```
- [ ] Phone вбудований в Student/Professor
- [ ] Departments вбудовані в Faculties

### 5. Перевірка Normalized Model
```javascript
// One-to-many
db.students.findOne({}, {name: 1, groupId: 1});

// Many-to-many
db.courses.findOne({}, {title: 1, participants: 1});
```
- [ ] One-to-many через references
- [ ] Many-to-many через масиви

### 6. Запуск Java програми

**📍 Де запускати:** В терміналі/командному рядку в директорії `mongodb`

**Важливо:** Спочатку перейдіть в директорію `mongodb`:
```bash
cd mongodb
```

**Windows (CMD):**
```cmd
cd mongodb
set MONGODB_URI=mongodb://admin:admin123@localhost:27017/university?authSource=admin
mvn clean compile exec:java
```

**Windows (PowerShell):**
```powershell
cd mongodb
$env:MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

**Linux/Mac:**
```bash
cd mongodb
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

**Або використати скрипт:**
```bash
# Windows
cd mongodb
start.bat

# Linux/Mac
cd mongodb
./start.sh
```

- [ ] Програма компілюється без помилок
- [ ] Виводить всі документи
- [ ] Виконує key-value запити (2+ умови)
- [ ] Виконує aggregation (4+ стадії, lookup, group)

---

## Що показати на захисті (5-10 хвилин)

### Хвилина 1-2: Структура БД
- Показати колекції
- Показати кількість документів
- Показати приклад embedded (Phone, Departments)

### Хвилина 3-4: Моделювання даних
- Пояснити embedded model
- Пояснити normalized model
- Показати приклади зв'язків

### Хвилина 5-7: Java програма
- Запустити програму
- Показати виведення документів
- Показати key-value запити
- Показати aggregation

### Хвилина 8-10: Відповіді на питання
- Чому embedded для Phone/Departments?
- Чому normalized для інших?
- Як працюють aggregation стадії?

---

## Готовність до захисту

- [ ] MongoDB працює
- [ ] База даних ініціалізована
- [ ] Java програма компілюється
- [ ] Всі функції працюють
- [ ] Готовий пояснити архітектуру
- [ ] Знаю відповіді на типові питання

**Готово до захисту! 🎓**

