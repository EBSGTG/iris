# Лабораторна робота №8: MongoDB - Моделювання даних та Java програма

## 📋 Мета роботи

Створити базу даних та колекції в MongoDB на основі діаграми класів з Practice 3, представити різні типи зв'язків (embedded та normalized), створити Java програму для роботи з базою даних.

---

## ✅ Вимоги та їх виконання

### 1. Створення бази даних та колекцій ✅

**Вимога:** Створити базу даних та колекції в MongoDB на основі діаграми класів з Practice 3.

**Виконання:**
- Створено базу даних `university`
- Створено 5 колекцій:
  - `faculties` - факультети
  - `professors` - професори
  - `groups` - групи студентів
  - `students` - студенти
  - `courses` - курси

**Файл:** `setup-with-auth.js`

---

### 2. Parent-Children Relationship (Embedded Model) ✅

**Вимога:** Представити parent-children зв'язки через embedded model.

**Виконання:**
- **Departments embedded в Faculties** - кафедри вбудовані як subdocuments в документи факультетів
- Це відображає parent-children relationship з діаграми класів

**Приклад структури:**
```json
{
  "_id": 1,
  "name": "Faculty of Computer Science",
  "departments": [
    {
      "_id": 1,
      "name": "Computer Science Department",
      "head": {...},
      "professors": [5, 6, 7]
    }
  ]
}
```

**Обґрунтування:**
- Department завжди належить одному Faculty
- Логічно зберігати разом для швидкого доступу
- Відповідає parent-children relationship з IRIS

---

### 3. Built-in Objects (Embedded Model) ✅

**Вимога:** Представити вбудовані об'єкти через embedded model.

**Виконання:**
- **Phone embedded в Person** - телефон вбудований в документи Student та Professor
- Phone є SerialObject з діаграми класів, тому вбудований

**Приклад структури:**
```json
{
  "_id": 1001,
  "name": "Alice Johnson",
  "phone": {
    "operator": "Verizon",
    "number": "555-1001"
  }
}
```

**Обґрунтування:**
- Phone - це SerialObject (вбудований об'єкт)
- Завжди належить одному Person
- Не має незалежного існування
- Відповідає embedded model з IRIS

---

### 4. One-to-Many та Reference (Normalized Model) ✅

**Вимога:** Представити one-to-many та reference зв'язки через normalized model.

**Виконання:**
- **One-to-Many через references:**
  - `Faculty` → `Group` (через `facultyId`)
  - `Faculty` → `Course` (через `facultyId`)
  - `Department` → `Professor` (через `departmentId`)
  - `Group` → `Student` (через `groupId`)
  - `Professor` → `Course` (через `professorId`)

- **Many-to-Many через масиви:**
  - `Course` ↔ `Student` (через масиви `participants` та `courses`)

**Приклад one-to-many:**
```json
// Student
{
  "_id": 1001,
  "name": "Alice Johnson",
  "groupId": 101,
  "groupCode": "CS-2024"
}

// Group
{
  "_id": 101,
  "code": "CS-2024"
}
```

**Приклад many-to-many:**
```json
// Course
{
  "_id": 201,
  "title": "Introduction to Computer Science",
  "participants": [1001, 1002, 1010]
}

// Student
{
  "_id": 1001,
  "name": "Alice Johnson",
  "courses": [201, 202]
}
```

**Обґрунтування:**
- One-to-many зв'язки нормалізовані для уникнення дублювання
- Many-to-many реалізовано через масиви ID
- Дозволяє незалежне оновлення об'єктів

---

### 5. Пропуск Streams ✅

**Вимога:** Пропустити streams при створенні структур документів.

**Виконання:**
- Поле `Avatar` (Stream) з класу `Person` не включено в структуру документів
- Використано "common sense" при створенні структур

---

### 6. Мінімум 4 документи в кожній колекції ✅

**Вимога:** Створити мінімум 4 документи в кожній колекції.

**Виконання:**
- `faculties`: 4 документи
- `professors`: 15 документів
- `groups`: 8 документів
- `students`: 12 документів
- `courses`: 9 документів

**Перевірка:**
```javascript
db.faculties.countDocuments();    // 4
db.professors.countDocuments();   // 15
db.groups.countDocuments();       // 8
db.students.countDocuments();     // 12
db.courses.countDocuments();      // 9
```

---

### 7. Java програма - Виведення всіх документів ✅

**Вимога:** Створити Java програму, яка виводить всі документи в колекціях.

**Виконання:**
- Реалізовано метод `printAllCollections()`
- Виводить всі документи з усіх 5 колекцій
- Показує повну структуру кожного документа

**Код:**
```java
public void printAllCollections() {
    printAllDocuments("faculties");
    printAllDocuments("professors");
    printAllDocuments("groups");
    printAllDocuments("students");
    printAllDocuments("courses");
}
```

**Результат:** Програма виводить всі документи з усіх колекцій у форматі JSON.

---

### 8. Java програма - Key-Value запити з 2+ умовами ✅

**Вимога:** Виконати key-value запити з мінімум 2 умовами.

**Виконання:**

#### Запит 1: Студенти 2024 року з більш ніж 1 курсом
- Умова 1: `enrollmentYear = 2024`
- Умова 2: `courses array size > 1`

**Код:**
```java
FindIterable<Document> results = students.find(
    Filters.and(
        Filters.eq("enrollmentYear", 2024),
        Filters.exists("courses")
    )
);
// Додаткова перевірка розміру масиву
```

**Результат:** Знаходить студентів, які навчаються з 2024 року та мають більше одного курсу.

#### Запит 2: Професори з PhD в факультеті ID 1
- Умова 1: `academicTitle = 'PhD'`
- Умова 2: `facultyId = 1`

**Код:**
```java
Bson professorFilter = Filters.and(
    Filters.eq("academicTitle", "PhD"),
    Filters.eq("facultyId", 1)
);
```

**Результат:** Знаходить професорів з докторським ступенем у факультеті Computer Science.

---

### 9. Java програма - Aggregation з 4+ стадіями ✅

**Вимога:** Виконати aggregation з мінімум 4 стадіями, обов'язково включаючи `$lookup` та `$group`.

**Виконання:**

#### Aggregation 1: Статистика факультетів

**Стадії (7 стадій):**
1. `$unwind` - Розгортання масиву departments
2. `$lookup` - Join з professors collection
3. `$lookup` - Join з groups collection
4. `$lookup` - Join з students collection
5. `$group` - Групування та підрахунок статистики
6. `$project` - Форматування виводу
7. `$sort` - Сортування за кількістю студентів

**Код:**
```java
AggregateIterable<Document> results = faculties.aggregate(
    Arrays.asList(
        Aggregates.unwind("$departments"),
        Aggregates.lookup("professors", "departments.professors", "_id", "departmentProfessors"),
        Aggregates.lookup("groups", "groups", "_id", "facultyGroups"),
        Aggregates.lookup("students", "facultyGroups._id", "groupId", "facultyStudents"),
        Aggregates.group(...),
        Aggregates.project(...),
        Aggregates.sort(Sorts.descending("totalStudents"))
    )
);
```

**Результат:** Статистика по кожному факультету:
- Кількість кафедр
- Кількість професорів
- Кількість груп
- Кількість студентів
- Середня кількість студентів на групу

#### Aggregation 2: Статистика курсів по професорах

**Стадії (7 стадій):**
1. `$lookup` - Join з professors
2. `$unwind` - Розгортання professor details
3. `$lookup` - Join з faculties
4. `$unwind` - Розгортання faculty details
5. `$group` - Групування по професорах
6. `$project` - Форматування виводу
7. `$sort` - Сортування за кількістю учасників

**Код:**
```java
AggregateIterable<Document> courseResults = courses.aggregate(
    Arrays.asList(
        Aggregates.lookup("professors", "professorId", "_id", "professorDetails"),
        Aggregates.unwind("$professorDetails"),
        Aggregates.lookup("faculties", "facultyId", "_id", "facultyDetails"),
        Aggregates.unwind("$facultyDetails"),
        Aggregates.group(...),
        Aggregates.project(...),
        Aggregates.sort(Sorts.descending("totalParticipants"))
    )
);
```

**Результат:** Статистика по кожному професору:
- Кількість курсів
- Загальна кількість кредитів
- Загальна кількість учасників
- Середня кількість учасників на курс

---

## 🏗️ Архітектура рішення

### Моделювання даних

#### Embedded Model (Вбудована модель)
- **Phone** → вбудований в Person (Student/Professor)
- **Departments** → вбудовані в Faculties (parent-children)

#### Normalized Model (Нормалізована модель)
- **One-to-Many:**
  - Faculty → Group (через `facultyId`)
  - Faculty → Course (через `facultyId`)
  - Department → Professor (через `departmentId`)
  - Group → Student (через `groupId`)
  - Professor → Course (через `professorId`)

- **Many-to-Many:**
  - Course ↔ Student (через масиви `participants` та `courses`)

### Структура проекту

```
mongodb/
├── docker-compose.yml              # MongoDB контейнер
├── docker-compose.java.yml         # MongoDB + Java контейнери
├── Dockerfile                      # Dockerfile для Java програми
├── setup-with-auth.js             # Скрипт ініціалізації БД
├── pom.xml                         # Maven конфігурація
├── run-java-docker.bat            # Скрипт запуску (Windows)
├── run-java-docker.sh             # Скрипт запуску (Linux/Mac)
├── start.bat                       # Скрипт запуску локально (Windows)
├── start.sh                        # Скрипт запуску локально (Linux/Mac)
└── src/
    └── main/
        └── java/
            └── com/
                └── university/
                    └── mongodb/
                        └── MongoDBUniversityApp.java
```

---

## 🚀 Запуск проекту

### Варіант 1: Все в Docker (рекомендовано)

**Windows:**
```cmd
cd mongodb
run-java-docker.bat
```

**Linux/Mac:**
```bash
cd mongodb
./run-java-docker.sh
```

### Варіант 2: MongoDB в Docker, Java локально

**Windows:**
```cmd
cd mongodb
start.bat
```

**Linux/Mac:**
```bash
cd mongodb
./start.sh
```

### Варіант 3: Вручну

```bash
# Запуск MongoDB
docker-compose up -d mongodb

# Запуск Java програми
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

---

## 📊 Результати виконання

### 1. База даних створена
- ✅ База даних `university` існує
- ✅ 5 колекцій створено
- ✅ Мінімум 4 документи в кожній колекції

### 2. Моделювання даних
- ✅ Embedded model для Phone та Departments
- ✅ Normalized model для one-to-many та many-to-many
- ✅ Всі зв'язки мають сенс та відповідають діаграмі класів

### 3. Java програма
- ✅ Виводить всі документи з усіх колекцій
- ✅ Виконує key-value запити з 2+ умовами
- ✅ Виконує aggregation з 4+ стадіями
- ✅ Використовує `$lookup` та `$group` стадії
- ✅ Всі запити та aggregation мають сенс

---

## 🔍 Приклади використання

### Перевірка embedded model

```javascript
// Phone embedded
db.students.findOne({}, {name: 1, phone: 1});

// Departments embedded
db.faculties.findOne({_id: 1}, {name: 1, departments: 1});
```

### Перевірка normalized model

```javascript
// One-to-many
db.students.findOne({}, {name: 1, groupId: 1});

// Many-to-many
db.courses.findOne({}, {title: 1, participants: 1});
```

### Запуск Java програми

Програма автоматично:
1. Виводить всі документи
2. Виконує key-value запити
3. Виконує aggregation pipelines
4. Показує результати

---

## 📝 Висновки

1. **Успішно створено** базу даних MongoDB на основі діаграми класів
2. **Правильно застосовано** embedded model для parent-children та built-in objects
3. **Правильно застосовано** normalized model для one-to-many та many-to-many зв'язків
4. **Реалізовано** Java програму з усіма вимогами
5. **Всі запити та aggregation** мають сенс та корисні для предметної області

Проект готовий до використання та демонстрації.

---

**Дата виконання:** 23 листопада 2025  
**Лабораторна робота:** №8 - MongoDB  
**Статус:** ✅ Виконано

