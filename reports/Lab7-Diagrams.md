# Діаграми для лабораторної роботи №7

## 1. Схема реляційної бази даних

### 1.1 ER-діаграма (Mermaid)

```mermaid
erDiagram
    FACULTY ||--o{ DEPARTMENT : "has (1:N)"
    FACULTY ||--|| PROFESSOR : "has Dean (1:1)"
    FACULTY ||--o{ GROUP : "has (1:N)"
    DEPARTMENT ||--o{ PROFESSOR : "has (1:N)"
    DEPARTMENT ||--|| PROFESSOR : "has Head (1:1)"
    PROFESSOR ||--o{ COURSE : "teaches (1:N)"
    PROFESSOR ||--o| GROUP : "curates (1:1)"
    GROUP ||--o{ STUDENT : "has (1:N)"
    STUDENT }o--o{ COURSE : "enrolled (N:M)"
    PERSON ||--|| PHONE : "has (embedded)"
    
    FACULTY {
        integer ID PK
        string Name UK
        integer DeanID FK
    }
    
    DEPARTMENT {
        integer ID PK
        string Name
        integer HeadID FK
        integer FacultyID FK
    }
    
    PROFESSOR {
        integer ID PK
        string Name
        string EmailAddress
        string AcademicTitle
        string Bio
        integer DepartmentID FK
    }
    
    STUDENT {
        integer ID PK
        string Name
        string EmailAddress
        string GroupCode FK
    }
    
    GROUP {
        string Code PK
        integer CuratorID FK
        integer FacultyID FK
    }
    
    COURSE {
        integer ID PK
        string Title
        integer Credits
        integer ProfessorID FK
    }
    
    PHONE {
        string Operator
        string Number
    }
```

### 1.2 Текстова схема

```
┌─────────────────────────────────────────────────────────────┐
│                    University Database Schema                │
└─────────────────────────────────────────────────────────────┘

┌──────────────────────┐
│      Faculty         │
├──────────────────────┤
│ PK: ID (INTEGER)     │
│      Name (STRING)   │ ← UNIQUE INDEX
│ FK: DeanID (INTEGER)│ → Professor.ID
└──────────────────────┘
         │
         │ 1:N (children)
         │
         ▼
┌──────────────────────┐
│     Department       │
├──────────────────────┤
│ PK: ID (INTEGER)     │
│      Name (STRING)   │
│ FK: HeadID (INTEGER) │ → Professor.ID
│ FK: FacultyID (INT)  │ → Faculty.ID (parent)
└──────────────────────┘
         │
         │ 1:N
         │
         ▼
┌──────────────────────┐
│     Professor        │
├──────────────────────┤
│ PK: ID (INTEGER)     │
│      Name (STRING)   │
│      EmailAddress    │
│      AcademicTitle   │
│      Bio             │
│ FK: DepartmentID    │ → Department.ID
│      Phone (embedded)│ → Phone (SerialObject)
└──────────────────────┘
         │
         │ 1:N
         │
         ▼
┌──────────────────────┐
│       Course         │
├──────────────────────┤
│ PK: ID (INTEGER)     │
│      Title (STRING)  │
│      Credits (INT)    │
│ FK: ProfessorID      │ → Professor.ID
└──────────────────────┘
         │
         │ N:M (via Participants list)
         │
         ▼
┌──────────────────────┐
│      Student         │
├──────────────────────┤
│ PK: ID (INTEGER)     │
│      Name (STRING)   │
│      EmailAddress    │
│ FK: GroupCode        │ → Group.Code (IDKEY)
│      Phone (embedded)│ → Phone (SerialObject)
│      Courses (array) │ → Course.ID (N:M)
└──────────────────────┘
         │
         │ N:1
         │
         ▼
┌──────────────────────┐
│       Group          │
├──────────────────────┤
│ PK: Code (STRING)    │ ← IDKEY
│ FK: CuratorID        │ → Professor.ID
│ FK: FacultyID        │ → Faculty.ID
└──────────────────────┘

┌──────────────────────┐
│       Phone          │
├──────────────────────┤
│      Operator        │ ← SerialObject (embedded)
│      Number          │
└──────────────────────┘
    (embedded in Person)

Relationships:
- Faculty 1:N Department (parent-child)
- Department 1:N Professor
- Professor 1:N Course
- Professor 1:1 Group (as Curator)
- Faculty 1:N Group
- Student N:1 Group
- Student N:M Course (via array/list)
- Person 1:1 Phone (embedded SerialObject)
```

---

## 2. Діаграма класів (Class Diagram)

### 2.1 UML Class Diagram (Mermaid)

```mermaid
classDiagram
    class Person {
        <<abstract>>
        +String Name
        +String EmailAddress
        +Phone Phone
        +Stream Avatar
        +String DisplayName*
        +DisplayNameGet() String
    }
    
    class Student {
        +Array Courses
        +Group Group
        +FindByGroup() Query
        +GetStudentInfo() Status
    }
    
    class Professor {
        +String AcademicTitle
        +String Bio
        +List Courses
        +Department Department
        +FindByDepartment() Query
        +GetProfessorInfo() Status
    }
    
    class Department {
        +String Name
        +Professor Head
        +Faculty Faculty
        +List Professors
        +FindByFaculty() Query
        +GetDepartmentInfo() Status
    }
    
    class Faculty {
        +String Name
        +Professor Dean
        +List Departments
        +List Groups
        +List Courses
        +FindByNamePattern() Query
    }
    
    class Group {
        +String Code
        +Professor Curator
        +Faculty Faculty
        +FindByFaculty() Query
    }
    
    class Course {
        +String Title
        +Integer Credits
        +Professor Professor
        +List Participants
        +FindByProfessor() Query
    }
    
    class Phone {
        <<SerialObject>>
        +String Operator
        +String Number
    }
    
    class DepartmentREST {
        <<REST Service>>
        +GetAll() Status
        +GetById() Status
        +Create() Status
        +Update() Status
        +Delete() Status
    }
    
    class DepartmentSOAP {
        <<SOAP Service>>
        +GetAllDepartments() List
        +GetDepartment() Info
        +CreateDepartment() String
        +UpdateDepartment() String
        +DeleteDepartment() String
    }
    
    class DepartmentInfo {
        +String ID
        +String Name
        +String HeadID
        +String HeadName
        +String FacultyID
        +String FacultyName
    }
    
    Person <|-- Student
    Person <|-- Professor
    Person *-- Phone : embedded
    Faculty "1" --> "*" Department : has
    Department "1" --> "*" Professor : has
    Department "1" --> "1" Professor : Head
    Faculty "1" --> "1" Professor : Dean
    Faculty "1" --> "*" Group : has
    Group "1" --> "*" Student : has
    Group "1" --> "1" Professor : Curator
    Professor "1" --> "*" Course : teaches
    Student "*" --> "*" Course : enrolled
    DepartmentREST ..> Department : uses
    DepartmentSOAP ..> Department : uses
    DepartmentSOAP ..> DepartmentInfo : returns
```

### 2.2 Текстова діаграма

```
┌─────────────────────────────────────────────────────────────┐
│                    Class Diagram (UML)                      │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────┐
│         %Persistent                  │
│         (IRIS Base Class)            │
└─────────────────────────────────────┘
                  ▲
                  │
┌─────────────────────────────────────┐
│         Person (Abstract)           │
├─────────────────────────────────────┤
│ + Name: String                      │
│ + EmailAddress: String              │
│ + Phone: Phone                      │
│ + Avatar: Stream                    │
│ + DisplayName: String (Calculated)  │
├─────────────────────────────────────┤
│ + DisplayNameGet(): String          │
└─────────────────────────────────────┘
         ▲                    ▲
         │                    │
         │                    │
┌──────────────────┐  ┌──────────────────┐
│    Student       │  │   Professor      │
├──────────────────┤  ├──────────────────┤
│ + Courses: Array │  │ + AcademicTitle  │
│ + Group: Group   │  │ + Bio: String    │
├──────────────────┤  │ + Courses: List  │
│ + FindByGroup()  │  │ + Department     │
│ + GetStudentInfo│  ├──────────────────┤
└──────────────────┘  │ + FindByDept()   │
                      │ + GetProfInfo()  │
                      └──────────────────┘
                              │
                              │ 1:N
                              │
                      ┌───────┴────────┐
                      │               │
              ┌───────▼──────┐  ┌─────▼──────┐
              │  Department  │  │   Course   │
              ├──────────────┤  ├────────────┤
              │ + Name       │  │ + Title    │
              │ + Head       │  │ + Credits  │
              │ + Faculty    │  │ + Professor│
              │ + Professors │  │ + Partici-  │
              ├──────────────┤  │   pants    │
              │ + FindByFac()│  ├────────────┤
              │ + GetDeptInfo│  │ + FindByProf│
              └──────────────┘  └────────────┘
                      │
                      │ N:1 (parent)
                      │
              ┌───────▼──────┐
              │   Faculty    │
              ├──────────────┤
              │ + Name       │
              │ + Dean       │
              │ + Departments│
              │ + Groups     │
              │ + Courses    │
              ├──────────────┤
              │ + FindByName │
              └──────────────┘
                      │
                      │ 1:N
                      │
              ┌───────▼──────┐
              │    Group     │
              ├──────────────┤
              │ + Code (IDKEY)│
              │ + Curator    │
              │ + Faculty    │
              ├──────────────┤
              │ + FindByFac()│
              └──────────────┘

┌─────────────────────────────────────┐
│         %SerialObject                 │
│         (IRIS Base Class)              │
└─────────────────────────────────────┘
                  ▲
                  │
         ┌────────┴────────┐
         │     Phone      │
         ├────────────────┤
         │ + Operator     │
         │ + Number       │
         └────────────────┘
         (embedded in Person)

┌─────────────────────────────────────┐
│      Web Services Classes           │
├─────────────────────────────────────┤
│  DepartmentREST (%CSP.REST)         │
│  - GetAll()                         │
│  - GetById()                        │
│  - Create()                         │
│  - Update()                         │
│  - Delete()                         │
├─────────────────────────────────────┤
│  DepartmentSOAP (%SOAP.WebService)  │
│  - GetAllDepartments()              │
│  - GetDepartment()                 │
│  - CreateDepartment()              │
│  - UpdateDepartment()              │
│  - DeleteDepartment()              │
├─────────────────────────────────────┤
│  DepartmentInfo                     │
│  - ID, Name, HeadID, HeadName      │
│  - FacultyID, FacultyName           │
└─────────────────────────────────────┘
```

**Легенда:**
- `+` - public property/method
- `▲` - inheritance (extends)
- `→` - relationship/reference
- `1:N` - one-to-many relationship
- `N:M` - many-to-many relationship
- `(Abstract)` - abstract class
- `(IDKEY)` - IDKEY index
- `(Calculated)` - computed property

---

## 3. Діаграма об'єктів (Object Diagram)

### 3.1 Object Diagram (Mermaid)

```mermaid
graph TD
    F1[faculty1: Faculty<br/>ID=1<br/>Name='Faculty of CS'<br/>Dean=dean1]
    D1[dept1: Department<br/>ID=1<br/>Name='CS Department'<br/>Head=dean1<br/>Faculty=faculty1]
    D2[dept2: Department<br/>ID=2<br/>Name='SE Department'<br/>Head=dean1<br/>Faculty=faculty1]
    P1[prof1: Professor<br/>ID=1<br/>Name='Dr. John Smith'<br/>Title='PhD'<br/>Department=dept1]
    PH1[phone1: Phone<br/>Operator='Verizon'<br/>Number='555-0100']
    G1[group1: Group<br/>Code='CS-2024'<br/>Curator=prof1<br/>Faculty=faculty1]
    S1[student1: Student<br/>ID=1<br/>Name='Alice Johnson'<br/>Group=group1]
    C1[course1: Course<br/>ID=1<br/>Title='Database Systems'<br/>Professor=prof1]
    
    F1 -->|1:N| D1
    F1 -->|1:N| D2
    F1 -->|1:1 Dean| P1
    D1 -->|1:N| P1
    D2 -->|1:1 Head| P1
    P1 -->|1:1 embedded| PH1
    F1 -->|1:N| G1
    G1 -->|1:1 Curator| P1
    G1 -->|1:N| S1
    P1 -->|1:N| C1
    S1 -.->|N:M| C1
```

### 3.2 Текстова діаграма об'єктів

```
┌─────────────────────────────────────────────────────────────┐
│              Object Diagram - Example Instance              │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────┐
│  faculty1:Faculty                    │
│  ─────────────────────────────────── │
│  ID = 1                              │
│  Name = "Faculty of Computer Science"│
│  Dean = dean1                        │
└──────────────┬──────────────────────┘
               │
               │ 1:N
               │
    ┌──────────┴──────────┐
    │                     │
┌───▼──────────┐  ┌───────▼──────────┐
│ dept1:       │  │ dept2:           │
│ Department   │  │ Department       │
│ ──────────── │  │ ─────────────── │
│ ID = 1       │  │ ID = 2           │
│ Name = "CS"  │  │ Name = "SE"      │
│ Head = dean1 │  │ Head = dean1     │
│ Faculty =    │  │ Faculty =        │
│   faculty1   │  │   faculty1       │
└──────┬───────┘  └──────────────────┘
       │
       │ 1:N
       │
┌──────▼──────────────────┐
│ prof1:Professor          │
│ ──────────────────────── │
│ ID = 1                   │
│ Name = "Dr. John Smith"  │
│ AcademicTitle = "PhD"    │
│ EmailAddress =           │
│   "john@university.edu"  │
│ Phone = phone1           │
│ Department = dept1       │
└──────────────────────────┘
       │
       │ 1:1 (embedded)
       │
┌──────▼──────────────────┐
│ phone1:Phone             │
│ ──────────────────────── │
│ Operator = "Verizon"     │
│ Number = "555-0100"      │
└──────────────────────────┘

┌─────────────────────────────────────┐
│  group1:Group                        │
│  ─────────────────────────────────── │
│  Code = "CS-2024"                    │
│  Curator = prof1                     │
│  Faculty = faculty1                  │
└──────────────┬──────────────────────┘
               │
               │ 1:N
               │
┌──────────────▼──────────────┐
│ student1:Student             │
│ ─────────────────────────── │
│ ID = 1                      │
│ Name = "Alice Johnson"      │
│ EmailAddress =              │
│   "alice@university.edu"    │
│ Phone = phone2              │
│ Group = group1              │
│ Courses = [course1, course2]│
└─────────────────────────────┘

┌─────────────────────────────────────┐
│  course1:Course                       │
│  ─────────────────────────────────── │
│  ID = 1                              │
│  Title = "Database Systems"          │
│  Credits = 3                         │
│  Professor = prof1                   │
│  Participants = [student1, student2]  │
└──────────────────────────────────────┘

Example REST Service Objects:

┌─────────────────────────────────────┐
│  deptObj:%DynamicObject              │
│  ─────────────────────────────────── │
│  ID = "1"                            │
│  Name = "Computer Science Dept"      │
│  HeadID = "1"                        │
│  HeadName = "Dr. John Smith"         │
│  FacultyID = "1"                     │
│  FacultyName = "Faculty of CS"       │
└──────────────────────────────────────┘

┌─────────────────────────────────────┐
│  deptInfo:DepartmentInfo            │
│  ─────────────────────────────────── │
│  ID = "1"                            │
│  Name = "Computer Science Dept"      │
│  HeadID = "1"                        │
│  HeadName = "Dr. John Smith"         │
│  FacultyID = "1"                     │
│  FacultyName = "Faculty of CS"       │
└──────────────────────────────────────┘
```

---

## 4. Діаграма послідовності (Sequence Diagram)

### 4.1 REST Service - Get All Departments (Mermaid)

```mermaid
sequenceDiagram
    participant Client as Browser/Client
    participant REST as REST Client
    participant Service as DepartmentREST
    participant DB as Database
    
    Client->>REST: GET /csp/rest/department
    REST->>Service: HTTP GET Request
    Service->>DB: SQL: SELECT * FROM Department
    DB-->>Service: Result Set
    Service->>Service: Build JSON Array
    Service-->>REST: JSON Response (200 OK)
    REST-->>Client: JSON Array
```

### 4.2 REST Service - Create Department (Mermaid)

```mermaid
sequenceDiagram
    participant Client as Browser/Client
    participant REST as REST Client
    participant Service as DepartmentREST
    participant DB as Database
    
    Client->>REST: POST /csp/rest/department<br/>{Name, HeadID, FacultyID}
    REST->>Service: HTTP POST with JSON
    Service->>Service: Parse JSON
    Service->>DB: Validate HeadID (Open Professor)
    DB-->>Service: Professor Object
    Service->>DB: Validate FacultyID (Open Faculty)
    DB-->>Service: Faculty Object
    Service->>DB: Save Department
    DB-->>Service: Department Saved (ID)
    Service-->>REST: 201 Created {id, message}
    REST-->>Client: Success Response
```

### 4.3 SOAP Service - Get All Departments (Mermaid)

```mermaid
sequenceDiagram
    participant Client as SOAP Client
    participant Service as DepartmentSOAP
    participant DB as Database
    
    Client->>Service: GetAllDepartments()
    Service->>DB: SQL: SELECT * FROM Department
    DB-->>Service: Result Set
    Service->>Service: Create ListOfObjects<br/>(DepartmentInfo)
    Service-->>Client: ListOfObjects
```

### 4.4 CSP Page - Create Department Workflow (Mermaid)

```mermaid
sequenceDiagram
    participant User as User (Browser)
    participant CSP as CSP Page<br/>(JavaScript)
    participant REST as REST Service
    participant Server as Server-Side<br/>(SQL)
    participant DB as Database
    
    User->>CSP: Click "Create" Button
    CSP->>User: Show Modal Form
    User->>CSP: Fill Form & Save
    CSP->>REST: POST /csp/rest/department<br/>{Name, HeadID, FacultyID}
    REST->>DB: Create & Save Department
    DB-->>REST: Department Saved
    REST-->>CSP: 201 Created {id, message}
    CSP->>User: Show Success Message
    CSP->>Server: Reload Page (GET data)
    Server->>DB: SQL: SELECT * FROM Department
    DB-->>Server: Result Set
    Server->>CSP: Render Table HTML
    CSP->>User: Updated Page with New Department
```

### 4.5 Текстові діаграми послідовності

#### 4.5.1 REST Service - Get All Departments

```
┌──────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
│  Client  │    │  REST Client │    │ Department   │    │  Database   │
│ (Browser)│    │              │    │    REST      │    │             │
└────┬─────┘    └──────┬───────┘    └──────┬───────┘    └──────┬──────┘
     │                  │                   │                    │
     │ GET /csp/rest/   │                   │                    │
     │    department    │                   │                    │
     ├─────────────────►│                   │                    │
     │                  │                   │                    │
     │                  │ HTTP Request      │                    │
     │                  ├──────────────────►│                    │
     │                  │                   │                    │
     │                  │                   │ SQL Query          │
     │                  │                   │ SELECT * FROM      │
     │                  │                   │   Department        │
     │                  │                   ├───────────────────►│
     │                  │                   │                    │
     │                  │                   │ Result Set         │
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │                   │ Build JSON Array   │
     │                  │                   │                    │
     │                  │ JSON Response     │                    │
     │                  │◄──────────────────┤                    │
     │                  │                   │                    │
     │ JSON Response    │                   │                    │
     │◄────────────────┤                   │                    │
     │                  │                   │                    │
```

#### 4.5.2 REST Service - Create Department

```
┌──────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
│  Client  │    │  REST Client │    │ Department   │    │  Database   │
│ (Browser)│    │              │    │    REST      │    │             │
└────┬─────┘    └──────┬───────┘    └──────┬───────┘    └──────┬──────┘
     │                  │                   │                    │
     │ POST /csp/rest/  │                   │                    │
     │    department    │                   │                    │
     │ {Name, HeadID,   │                   │                    │
     │  FacultyID}      │                   │                    │
     ├─────────────────►│                   │                    │
     │                  │                   │                    │
     │                  │ HTTP POST         │                    │
     │                  │ with JSON body    │                   │
     │                  ├──────────────────►│                    │
     │                  │                   │                    │
     │                  │                   │ Parse JSON         │
     │                  │                   │                    │
     │                  │                   │ Create Department  │
     │                  │                   │ object             │
     │                  │                   │                    │
     │                  │                   │ Validate HeadID    │
     │                  │                   │ (Open Professor)    │
     │                  │                   ├───────────────────►│
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │                   │ Validate FacultyID │
     │                  │                   │ (Open Faculty)     │
     │                  │                   ├───────────────────►│
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │                   │ Save Department    │
     │                  │                   ├───────────────────►│
     │                  │                   │                    │
     │                  │                   │ Department Saved   │
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │ 201 Created      │                    │
     │                  │ {id, message}    │                    │
     │                  │◄──────────────────┤                    │
     │                  │                   │                    │
     │ 201 Created      │                   │                    │
     │◄─────────────────┤                   │                    │
     │                  │                   │                    │
```

#### 4.5.3 SOAP Service - Get All Departments

```
┌──────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
│  Client  │    │ SOAP Client  │    │ Department   │    │  Database   │
│          │    │              │    │    SOAP      │    │             │
└────┬─────┘    └──────┬───────┘    └──────┬───────┘    └──────┬──────┘
     │                  │                   │                    │
     │ GetAllDepartments│                   │                    │
     │     ()           │                   │                    │
     ├─────────────────►│                   │                    │
     │                  │                   │                    │
     │                  │ SOAP Request      │                    │
     │                  ├──────────────────►│                    │
     │                  │                   │                    │
     │                  │                   │ SQL Query          │
     │                  │                   │ SELECT * FROM      │
     │                  │                   │   Department       │
     │                  │                   ├───────────────────►│
     │                  │                   │                    │
     │                  │                   │ Result Set         │
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │                   │ Create List        │
     │                  │                   │ of DepartmentInfo   │
     │                  │                   │                    │
     │                  │ SOAP Response     │                    │
     │                  │ (ListOfObjects)   │                    │
     │                  │◄──────────────────┤                    │
     │                  │                   │                    │
     │ ListOfObjects    │                   │                    │
     │◄─────────────────┤                   │                    │
     │                  │                   │                    │
```

#### 4.5.4 CSP Page - Create Department Workflow

```
┌──────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
│  User    │    │  CSP Page    │    │  REST        │    │  Database   │
│ (Browser)│    │  (JavaScript)│    │  Service     │    │             │
└────┬─────┘    └──────┬───────┘    └──────┬───────┘    └──────┬──────┘
     │                  │                   │                    │
     │ Click "Create"   │                   │                    │
     │   button         │                   │                    │
     ├─────────────────►│                   │                    │
     │                  │                   │                    │
     │                  │ Show Modal        │                    │
     │                  │                   │                    │
     │ Modal Form       │                   │                    │
     │◄─────────────────┤                   │                    │
     │                  │                   │                    │
     │ Fill form &      │                   │                    │
     │   click Save     │                   │                    │
     ├─────────────────►│                   │                    │
     │                  │                   │                    │
     │                  │ POST /csp/rest/   │                    │
     │                  │    department     │                    │
     │                  │ {Name, HeadID,    │                    │
     │                  │  FacultyID}        │                    │
     │                  ├──────────────────►│                    │
     │                  │                   │                    │
     │                  │                   │ Create & Save      │
     │                  │                   │ Department         │
     │                  │                   ├───────────────────►│
     │                  │                   │                    │
     │                  │                   │ Department Saved   │
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │ 201 Created       │                    │
     │                  │ {id, message}    │                    │
     │                  │◄──────────────────┤                    │
     │                  │                   │                    │
     │                  │ Show Success      │                    │
     │                  │   Message         │                    │
     │                  │                   │                    │
     │                  │ Reload Page       │                    │
     │                  │ (GET data)        │                    │
     │                  ├──────────────────►│                    │
     │                  │                   │                    │
     │                  │                   │ SQL Query          │
     │                  │                   │ (server-side)      │
     │                  │                   ├───────────────────►│
     │                  │                   │                    │
     │                  │                   │ Result Set         │
     │                  │                   │◄───────────────────┤
     │                  │                   │                    │
     │                  │ Render Table      │                    │
     │                  │ with new dept     │                    │
     │                  │                   │                    │
     │ Updated Page     │                   │                    │
     │◄─────────────────┤                   │                    │
     │                  │                   │                    │
```

---

## 5. Опис зв'язків між класами

### 5.1 Наслідування (Inheritance)
- `Student` extends `Person`
- `Professor` extends `Person`
- `Person` extends `%Persistent` (abstract)

### 5.2 Композиція (Composition)
- `Person` contains `Phone` (SerialObject - embedded)
- `Phone` is embedded in `Person` objects

### 5.3 Асоціації (Associations)

**One-to-Many:**
- `Faculty` 1:N `Department` (parent-child relationship)
- `Department` 1:N `Professor`
- `Professor` 1:N `Course`
- `Faculty` 1:N `Group`
- `Group` 1:N `Student`

**Many-to-Many:**
- `Student` N:M `Course` (via array/list)

**One-to-One:**
- `Faculty` 1:1 `Professor` (as Dean)
- `Group` 1:1 `Professor` (as Curator)
- `Department` 1:1 `Professor` (as Head)

### 5.4 Залежності (Dependencies)
- `DepartmentREST` depends on `Department`
- `DepartmentSOAP` depends on `Department` and `DepartmentInfo`
- `RESTClient` depends on `DepartmentREST`
- `SOAPClient` depends on `DepartmentSOAP`

---

## 6. Примітки до діаграм

### 6.1 Реляційна схема
- `Phone` не має окремої таблиці (SerialObject, embedded)
- `Group.Code` використовується як IDKEY замість числового ID
- Зв'язки N:M реалізовані через масиви/списки в IRIS

### 6.2 Діаграма класів
- Показано всі основні класи з Lab 4
- Додано веб-сервіси з Lab 7
- Використано UML-нотацію

### 6.3 Діаграма об'єктів
- Показано приклади екземплярів об'єктів
- Демонструє зв'язки між об'єктами
- Включено об'єкти веб-сервісів

### 6.4 Діаграма послідовності
- Показано основні сценарії використання
- REST API операції
- SOAP API операції
- CSP сторінка з REST інтеграцією

---

**Дата створення**: 23 листопада 2025  
**Лабораторна робота**: №7 - Веб-сервіси та CSP  
**Варіант**: Відповідно до структури класів з Lab 4

