# 📋 Інструкція для демонстрації лабораторної роботи

## ✅ Чеклист виконання вимог

### 1. База даних та колекції MongoDB ✅

**Що показати:**
- База даних `university` створена
- 5 колекцій: `faculties`, `professors`, `groups`, `students`, `courses`

**Як продемонструвати:**
```bash
# Запустити MongoDB
docker-compose up -d mongodb

# Підключитися до MongoDB з автентифікацією
docker exec -it mongodb-university mongosh -u admin -p admin123 --authenticationDatabase admin

# В MongoDB shell:
use university;
show collections;
```

**Очікуваний результат:**
```
faculties
professors
groups
students
courses
```

---

### 2. Embedded Model (Вбудована модель) ✅

**Що показати:**
- **Phone** вбудований в Person (Student/Professor)
- **Departments** вбудовані в Faculties (parent-children relationship)

**Як продемонструвати:**

#### 2.1 Phone embedded в Person:
```javascript
// В MongoDB shell (після підключення з автентифікацією):
use university;
db.students.findOne({}, {name: 1, phone: 1});
db.professors.findOne({}, {name: 1, phone: 1});
```

**Очікуваний результат:**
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

#### 2.2 Departments embedded в Faculties:
```javascript
use university;
db.faculties.findOne({_id: 1}, {name: 1, departments: 1});
```

**Очікуваний результат:**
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
    },
    {
      "_id": 2,
      "name": "Software Engineering Department",
      ...
    }
  ]
}
```

**Пояснення:**
- Phone - це embedded object (SerialObject з діаграми)
- Departments - parent-children relationship (embedded subdocuments)

---

### 3. Normalized Model (Нормалізована модель) ✅

**Що показати:**
- One-to-many зв'язки через references (ID)
- Many-to-many через масиви

**Як продемонструвати:**

#### 3.1 Group → Student (one-to-many):
```javascript
use university;
// Показати, що студенти посилаються на групи через groupId
db.students.findOne({}, {name: 1, groupId: 1, groupCode: 1});
db.groups.findOne({}, {code: 1, _id: 1});
```

**Очікуваний результат:**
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

#### 3.2 Course → Student (many-to-many):
```javascript
use university;
// Показати, що курси мають масив participant IDs
db.courses.findOne({}, {title: 1, participants: 1});
db.students.findOne({}, {name: 1, courses: 1});
```

**Очікуваний результат:**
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

**Пояснення:**
- One-to-many: Group → Student через `groupId` reference
- Many-to-many: Course ↔ Student через масиви `participants` та `courses`

---

### 4. Мінімум 4 документи в кожній колекції ✅

**Як продемонструвати:**
```javascript
use university;
db.faculties.countDocuments();
db.professors.countDocuments();
db.groups.countDocuments();
db.students.countDocuments();
db.courses.countDocuments();
```

**Очікуваний результат:**
```
faculties: 4
professors: 15
groups: 8
students: 12
courses: 9
```

**Перевірка конкретних документів:**
```javascript
use university;
db.faculties.find().limit(4);
db.professors.find().limit(4);
db.groups.find().limit(4);
db.students.find().limit(4);
db.courses.find().limit(4);
```

---

### 5. Java програма - Виведення всіх документів ✅

**Як продемонструвати:**
```bash
# Запустити Java програму
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

**Що показати:**
- Програма виводить всі документи з усіх колекцій
- Видно структуру кожного документа
- Видно embedded objects (phone, departments)

**Очікуваний вивід:**
```
========================================
PRINTING ALL DOCUMENTS IN ALL COLLECTIONS
========================================

========================================
ALL DOCUMENTS IN COLLECTION: FACULTIES
========================================

Document #1:
{
  "_id": 1,
  "name": "Faculty of Computer Science",
  "dean": {...},
  "departments": [...],
  ...
}
...
```

---

### 6. Java програма - Key-Value запити з 2+ умовами ✅

**Як продемонструвати:**
Програма автоматично виконує запити при запуску.

**Запит 1: Студенти 2024 року з більш ніж 1 курсом**
- Умова 1: `enrollmentYear = 2024`
- Умова 2: `courses array size > 1`

**Очікуваний вивід:**
```
KEY-VALUE QUERY: Students enrolled in 2024 with more than 1 course
========================================

Query conditions:
1. enrollmentYear = 2024
2. Number of courses > 1

Results:

Student #1:
  Name: Alice Johnson
  Email: alice.johnson@student.university.edu
  Group: CS-2024
  Enrollment Year: 2024
  Courses: [201, 202]
  Course Count: 2
...
```

**Запит 2: Професори з PhD в факультеті ID 1**
- Умова 1: `academicTitle = 'PhD'`
- Умова 2: `facultyId = 1`

**Очікуваний вивід:**
```
KEY-VALUE QUERY: Professors with PhD title in Faculty ID 1
----------------------------------------------------------

Query conditions:
1. academicTitle = 'PhD'
2. facultyId = 1

Results:

Professor #1:
  Name: Dr. John Smith
  Title: PhD
  Faculty ID: 1
  ...
```

**Що показати:**
- Обидва запити мають мінімум 2 умови
- Результати відповідають умовам
- Запити мають сенс для предметної області

---

### 7. Java програма - Aggregation з 4+ стадіями ✅

**Як продемонструвати:**
Програма автоматично виконує aggregation при запуску.

**Aggregation 1: Статистика факультетів**

**Стадії:**
1. `$unwind` - Розгортання масиву departments
2. `$lookup` - Join з professors
3. `$lookup` - Join з groups
4. `$lookup` - Join з students
5. `$group` - Групування та підрахунок статистики
6. `$project` - Форматування виводу
7. `$sort` - Сортування

**Очікуваний вивід:**
```
AGGREGATION PIPELINE: Faculty Statistics with Department and Student Counts
========================================

Aggregation Pipeline Stages:
1. $unwind - Expand departments array
2. $lookup - Join with professors collection
3. $lookup - Join with groups collection
4. $lookup - Join with students collection
5. $group - Calculate statistics
6. $project - Format output
7. $sort - Sort by total students

Results:

Faculty #1:
  Faculty ID: 1
  Faculty Name: Faculty of Computer Science
  Total Departments: 2
  Total Professors: 5
  Total Groups: 3
  Total Students: 5
  Avg Students per Group: 1.67
...
```

**Aggregation 2: Статистика курсів по професорах**

**Стадії:**
1. `$lookup` - Join з professors
2. `$unwind` - Розгортання professor details
3. `$lookup` - Join з faculties
4. `$unwind` - Розгортання faculty details
5. `$group` - Групування по професорах
6. `$project` - Форматування виводу
7. `$sort` - Сортування

**Очікуваний вивід:**
```
AGGREGATION PIPELINE: Course Statistics by Professor
========================================

Aggregation Pipeline Stages:
1. $lookup - Join with professors
2. $unwind - Expand professor details
3. $lookup - Join with faculties
4. $unwind - Expand faculty details
5. $group - Calculate statistics by professor
6. $project - Format output
7. $sort - Sort by total participants

Results:

Professor #1:
  Professor ID: 5
  Name: Dr. Alice Davis
  Title: PhD
  Total Courses: 2
  Total Credits: 6
  Total Participants: 4
  Avg Participants per Course: 2.0
...
```

**Що показати:**
- Обидва aggregation мають мінімум 4 стадії
- Використано `$lookup` (обов'язково)
- Використано `$group` (обов'язково)
- Результати мають сенс та корисні

---

## 🎯 План демонстрації (5-10 хвилин)

### Крок 1: Показати структуру бази даних (1-2 хв)
```bash
docker exec -it mongodb-university mongosh
use university;
show collections;
db.faculties.countDocuments();
```

### Крок 2: Показати embedded model (1-2 хв)
```javascript
use university;
// Phone embedded
db.students.findOne({}, {name: 1, phone: 1});

// Departments embedded
db.faculties.findOne({_id: 1}, {name: 1, departments: 1});
```

### Крок 3: Показати normalized model (1-2 хв)
```javascript
use university;
// One-to-many
db.students.findOne({}, {name: 1, groupId: 1});

// Many-to-many
db.courses.findOne({}, {title: 1, participants: 1});
```

### Крок 4: Запустити Java програму (3-5 хв)
```bash
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

**Показати:**
- Виведення всіх документів
- Key-value запити з результатами
- Aggregation з результатами

### Крок 5: Пояснити архітектуру (1-2 хв)
- Чому Phone embedded (SerialObject)
- Чому Departments embedded (parent-children)
- Чому інші зв'язки normalized (one-to-many, many-to-many)

---

## 📝 Що підготувати для захисту

1. **Скріншоти або відео:**
   - Структура бази даних
   - Приклади embedded документів
   - Приклади normalized документів
   - Результати Java програми

2. **Код:**
   - `setup.js` - створення бази даних
   - `MongoDBUniversityApp.java` - Java програма
   - `docker-compose.yml` - конфігурація Docker

3. **Пояснення:**
   - Чому обрано embedded для Phone та Departments
   - Чому обрано normalized для інших зв'язків
   - Як працюють aggregation pipelines

---

## ✅ Фінальний чеклист

- [ ] MongoDB запущено в Docker
- [ ] База даних `university` створена
- [ ] 5 колекцій створено
- [ ] Мінімум 4 документи в кожній колекції
- [ ] Phone embedded в Person показано
- [ ] Departments embedded в Faculties показано
- [ ] Normalized зв'язки показано
- [ ] Java програма компілюється
- [ ] Java програма виводить всі документи
- [ ] Key-value запити працюють (2+ умови)
- [ ] Aggregation працює (4+ стадії, lookup, group)
- [ ] Всі результати мають сенс

---

## 🎓 Додаткові питання, які можуть запитати

1. **Чому Phone embedded, а не окрема колекція?**
   - Phone - це SerialObject (вбудований об'єкт)
   - Завжди належить одному Person
   - Не має незалежного існування

2. **Чому Departments embedded в Faculties?**
   - Parent-children relationship
   - Department завжди належить одному Faculty
   - Логічно зберігати разом для швидкого доступу

3. **Чому Groups, Students, Courses normalized?**
   - One-to-many та many-to-many зв'язки
   - Можуть змінюватися незалежно
   - Нормалізація дозволяє уникнути дублювання

4. **Як працює $lookup в aggregation?**
   - Виконує left outer join між колекціями
   - Дозволяє об'єднувати дані з різних колекцій
   - Аналогічно SQL JOIN

5. **Як працює $group?**
   - Групує документи за заданими полями
   - Дозволяє обчислювати агрегати (sum, avg, count)
   - Аналогічно SQL GROUP BY

---

**Успіхів на захисті! 🚀**

