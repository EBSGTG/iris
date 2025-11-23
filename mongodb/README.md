# MongoDB University Management System

This project implements a MongoDB database and Java application based on the class diagram from Practice 3.

## 📋 Project Structure

```
mongodb/
├── docker-compose.yml              # Docker Compose for MongoDB only
├── docker-compose.java.yml         # Docker Compose with MongoDB + Java app
├── Dockerfile                      # Dockerfile for Java application
├── setup-with-auth.js             # MongoDB setup script (with auth)
├── pom.xml                         # Maven configuration
├── README.md                       # This file
├── QUICKSTART.md                   # Quick start guide
├── HOW_TO_RUN.md                   # Detailed run instructions
├── DEMONSTRATION.md                # Demonstration guide
├── CHECKLIST.md                    # Checklist for defense
├── run-java-docker.bat             # Run Java in Docker (Windows)
├── run-java-docker.sh              # Run Java in Docker (Linux/Mac)
├── start.bat                       # Run locally (Windows)
├── start.sh                        # Run locally (Linux/Mac)
├── reports/
│   └── Lab8-Report.md              # Lab report
└── src/
    └── main/
        └── java/
            └── com/
                └── university/
                    └── mongodb/
                        └── MongoDBUniversityApp.java
```

## 🐳 Docker Setup (Recommended)

### Quick Start

**Linux/Mac:**
```bash
chmod +x start.sh
./start.sh
```

**Windows:**
```cmd
start.bat
```

### Manual Docker Setup

1. **Start MongoDB container:**
```bash
docker-compose up -d mongodb
```

2. **Wait for MongoDB to be ready:**
```bash
docker exec mongodb-university mongosh --eval "db.runCommand('ping')"
```

3. **Initialize database (if not auto-initialized):**
```bash
docker exec -i mongodb-university mongosh < setup.js
```

4. **Run Java application:**
```bash
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"
mvn clean compile exec:java
```

### Full Docker Setup (MongoDB + Java App)

Run everything in Docker:

**Windows:**
```cmd
run-java-docker.bat
```

**Linux/Mac:**
```bash
chmod +x run-java-docker.sh
./run-java-docker.sh
```

**Або вручну:**
```bash
docker-compose -f docker-compose.java.yml up --build
```

## 🗄️ Database Structure

### Collections

1. **faculties** - Parent collection with embedded departments
   - Contains departments as subdocuments (parent-children relationship)
   - References to groups and courses

2. **departments** - Embedded in faculties (parent-children relationship)
   - Embedded as subdocuments within faculty documents
   - Contains head professor information

3. **professors** - Normalized collection
   - References to faculty and department
   - Embedded phone object

4. **groups** - Normalized collection
   - References to faculty and curator (professor)
   - Contains group code and student count

5. **students** - Normalized collection
   - References to group
   - Embedded phone object
   - Array of course IDs

6. **courses** - Normalized collection
   - References to professor and faculty
   - Array of participant (student) IDs

### Data Modeling Decisions

- **Embedded Model**: 
  - `Phone` embedded in `Person` (Student/Professor)
  - `Departments` embedded in `Faculties` (parent-children relationship)
  
- **Normalized Model**:
  - `Group` → `Student` (one-to-many via reference)
  - `Faculty` → `Group` (one-to-many via reference)
  - `Faculty` → `Course` (one-to-many via reference)
  - `Department` → `Professor` (one-to-many via reference)
  - `Course` → `Professor` (many-to-one via reference)
  - `Course` → `Student` (many-to-many via array of IDs)

## 🚀 Setup Instructions

### Prerequisites

1. **Docker** and **Docker Compose** installed
2. **Java 11+** installed (if running Java app locally)
3. **Maven** installed (if running Java app locally)

### Step 1: Start MongoDB with Docker

```bash
docker-compose up -d mongodb
```

MongoDB will be available at:
- **Host**: `localhost`
- **Port**: `27017`
- **Username**: `admin`
- **Password**: `admin123`
- **Database**: `university`

### Step 2: Initialize Database

The setup script runs automatically when the container starts for the first time. If you need to reinitialize:

```bash
docker exec -i mongodb-university mongosh < setup.js
```

Or manually:

```bash
docker exec -i mongodb-university mongosh < setup.js
```

### Step 3: Run Java Application

#### Option A: Run Locally (Recommended)

```bash
# Set connection string
export MONGODB_URI="mongodb://admin:admin123@localhost:27017/university?authSource=admin"

# Compile and run
mvn clean compile exec:java
```

#### Option B: Run in Docker

```bash
docker-compose -f docker-compose.full.yml up --build
```

## 📊 Application Features

The Java application performs three main operations:

### 1. Print All Documents

Prints all documents from all collections:
- faculties
- professors
- groups
- students
- courses

### 2. Key-Value Queries

Performs queries with at least 2 conditions:

**Query 1**: Find students enrolled in 2024 with more than 1 course
- Condition 1: `enrollmentYear = 2024`
- Condition 2: `courses array size > 1`

**Query 2**: Find professors with PhD title in Faculty ID 1
- Condition 1: `academicTitle = 'PhD'`
- Condition 2: `facultyId = 1`

### 3. Aggregation Pipelines

Performs aggregations with at least 4 stages including `$lookup` and `$group`:

**Aggregation 1**: Faculty Statistics
- Stage 1: `$unwind` - Expand departments array
- Stage 2: `$lookup` - Join with professors
- Stage 3: `$lookup` - Join with groups
- Stage 4: `$lookup` - Join with students
- Stage 5: `$group` - Calculate statistics
- Stage 6: `$project` - Format output
- Stage 7: `$sort` - Sort results

**Aggregation 2**: Course Statistics by Professor
- Stage 1: `$lookup` - Join with professors
- Stage 2: `$unwind` - Expand professor details
- Stage 3: `$lookup` - Join with faculties
- Stage 4: `$unwind` - Expand faculty details
- Stage 5: `$group` - Calculate statistics
- Stage 6: `$project` - Format output
- Stage 7: `$sort` - Sort results

## 🔍 Verification

After starting MongoDB, verify the data:

```bash
# Connect to MongoDB
docker exec -it mongodb-university mongosh

# In MongoDB shell:
use university;

# Count documents
db.faculties.countDocuments();
db.professors.countDocuments();
db.groups.countDocuments();
db.students.countDocuments();
db.courses.countDocuments();

# View sample documents
db.faculties.findOne();
db.professors.findOne();
db.groups.findOne();
db.students.findOne();
db.courses.findOne();
```

## 🛠️ Docker Commands

```bash
# Start MongoDB
docker-compose up -d mongodb

# Stop MongoDB
docker-compose stop mongodb

# Stop and remove containers
docker-compose down

# Remove containers and volumes (WARNING: deletes data)
docker-compose down -v

# View logs
docker-compose logs -f mongodb

# Access MongoDB shell
docker exec -it mongodb-university mongosh

# Access MongoDB shell with authentication
docker exec -it mongodb-university mongosh -u admin -p admin123 --authenticationDatabase admin
```

## 📝 Sample Data

Each collection contains at least 4 documents:

- **Faculties**: 4 faculties (Computer Science, Engineering, Mathematics, Physics)
- **Departments**: 5 departments (embedded in faculties)
- **Professors**: 15 professors
- **Groups**: 8 groups
- **Students**: 12 students
- **Courses**: 9 courses

## 🔧 Configuration

### MongoDB Connection

The Java application uses the following connection strings:

- **With authentication**: `mongodb://admin:admin123@localhost:27017/university?authSource=admin`
- **Without authentication**: `mongodb://localhost:27017`

You can override the connection string using the `MONGODB_URI` environment variable.

### Docker Environment Variables

In `docker-compose.yml`:
- `MONGO_INITDB_ROOT_USERNAME`: MongoDB root username (default: `admin`)
- `MONGO_INITDB_ROOT_PASSWORD`: MongoDB root password (default: `admin123`)
- `MONGO_INITDB_DATABASE`: Initial database name (default: `university`)

## 📚 Dependencies

- **MongoDB**: 7.0 (Docker image)
- **MongoDB Java Driver**: 4.11.1
- **BSON**: 4.11.1
- **Java**: 11+
- **Maven**: 3.6+

## 🎯 Requirements Fulfilled

✅ Database and collections created based on Practice 3 class diagram  
✅ Parent-children relationship represented using embedded model  
✅ Built-in objects (Phone) represented using embedded model  
✅ One-to-many relationships represented using normalized model  
✅ References used for normalized relationships  
✅ Streams skipped (as requested)  
✅ At least 4 documents in each collection  
✅ Java program with MongoDB driver  
✅ Prints all documents in collections  
✅ Key-value queries with at least 2 conditions  
✅ Aggregation with at least 4 stages  
✅ Lookup and group stages included  
✅ All collections, documents, and queries make sense  
✅ Docker setup for easy deployment  

## 🐛 Troubleshooting

### MongoDB won't start

```bash
# Check if port 27017 is already in use
netstat -an | grep 27017

# Check Docker logs
docker-compose logs mongodb
```

### Connection refused

Make sure MongoDB container is running:
```bash
docker ps | grep mongodb
```

### Authentication failed

Use the correct connection string:
```
mongodb://admin:admin123@localhost:27017/university?authSource=admin
```

### Data not initialized

Run setup script manually:
```bash
docker exec -i mongodb-university mongosh < setup.js
```

## 📄 License

This project is created for educational purposes.
