# Lab 3 Report: Object-Oriented Class Design

**Student**: [Your Name]  
**Date**: October 11, 2025  
**Subject**: InterSystems IRIS ObjectScript Programming  
**Lab**: Object-Oriented Class Design with Inheritance and Relationships

---

## 📋 **Lab Objectives**

Design and implement a comprehensive object-oriented class system using InterSystems IRIS ObjectScript that demonstrates:

- Inheritance from abstract classes
- Single literal properties
- References between classes
- Built-in objects
- Collections (lists and arrays)
- Character and binary streams
- One-many and parent-child relationships
- Required and unique properties
- Value constraints (minval/maxval, minlen/maxlen)

---

## 🎯 **Subject Area Chosen**

**University Management System** - A comprehensive system for managing academic institutions with departments, faculty, staff, students, courses, and enrollments.

---

## 🏗️ **Class Design Overview**

### **Class Hierarchy**

```
                    ┌─────────────────────────────────┐
                    │         Person                  │ (Abstract)
                    │                                 │
                    │ - Name: String [Required]       │
                    │ - BirthDate: Date               │
                    │ - Email: String [Required]      │
                    │ - Phone: String                 │
                    │                                 │
                    │ + GetAge(): Integer             │
                    │ + GetFullName(): String         │
                    └─────────────────────────────────┘
                                    │
                                    │ (Inheritance)
                                    │
                    ┌───────────────┼───────────────┐
                    │               │               │
                    ▼               ▼               ▼
        ┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐
        │     Student     │ │    Professor    │ │    Staff        │
        │                 │ │                 │ │                 │
        │ - StudentID:    │ │ - ProfessorID:  │ │ - StaffID:      │
        │   String        │ │   String        │ │   String        │
        │ - GPA: Float    │ │ - Salary:       │ │ - Position:     │
        │ - Credits:      │ │   Decimal       │ │   String        │
        │   Integer       │ │ - Specialization│ │ - HireDate:     │
        │ - Photo:        │ │   : String      │ │   Date          │
        │   BinaryStream  │ │                 │ │ - Resume:       │
        │ - Bio:          │ │                 │ │   CharacterStream│
        │   CharacterStream│                 │ │                 │
        │                 │                 │ │                 │
        │ + Enroll():     │ │ + Teach():      │ │ + Work():       │
        │   Boolean       │ │   Boolean       │ │   Boolean       │
        └─────────────────┘ └─────────────────┘ └─────────────────┘
                    │               │               │
                    │               │               │
                    │               │               │
                    ▼               ▼               ▼
        ┌─────────────────────────────────────────────────────────┐
        │                  Department                             │
        │                                                         │
        │ - DepartmentID: String [Required, Unique]               │
        │ - Name: String [Required, MinLen:3, MaxLen:50]          │
        │ - Budget: Decimal [MinVal:0, MaxVal:1000000]           │
        │ - FoundedYear: Integer                                  │
        │ - Description: String                                   │
        │ - Logo: BinaryStream                                    │
        │                                                         │
        │ + CalculateBudget(): Decimal                           │
        │ + GetEmployeeCount(): Integer                          │
        └─────────────────────────────────────────────────────────┘
                    │
                    │ (One-Many)
                    │
                    ▼
        ┌─────────────────────────────────────────────────────────┐
        │                    Course                               │
        │                                                         │
        │ - CourseID: String [Required, Unique]                   │
        │ - Title: String [Required, MinLen:5, MaxLen:100]       │
        │ - Credits: Integer [MinVal:1, MaxVal:6]                │
        │ - Description: String                                   │
        │ - Syllabus: CharacterStream                             │
        │ - Prerequisites: List<String>                           │
        │ - Tags: Array<String>                                   │
        │                                                         │
        │ + AddPrerequisite(): Boolean                           │
        │ + GetEnrollmentCount(): Integer                        │
        └─────────────────────────────────────────────────────────┘
                    │
                    │ (One-Many)
                    │
                    ▼
        ┌─────────────────────────────────────────────────────────┐
        │                Enrollment                               │
        │                                                         │
        │ - EnrollmentID: String                                  │
        │ - Semester: String                                      │
        │ - Grade: String                                         │
        │ - EnrollmentDate: Date                                  │
        │ - Status: String                                        │
        │                                                         │
        │ + CalculateGPA(): Float                                │
        │ + IsPassed(): Boolean                                  │
        └─────────────────────────────────────────────────────────┘
```

---

## ✅ **Requirements Implementation**

### **1. Inheritance from Abstract Class**
- **`Person`** (Abstract base class)
  - Properties: Name, BirthDate, Email, Phone
  - Methods: GetAge(), GetFullName()
- **Inherited Classes**: `Student`, `Professor`, `Staff`
  - All inherit common person properties and methods
  - Each overrides `GetFullName()` for specific formatting

### **2. Single Literal Properties**
- **Student**: StudentID, GPA, Credits
- **Professor**: ProfessorID, Salary, Specialization
- **Staff**: StaffID, Position, HireDate
- **Department**: DepartmentID, Name, Budget, FoundedYear, Description
- **Course**: CourseID, Title, Credits, Description
- **Enrollment**: EnrollmentID, Semester, Grade, EnrollmentDate, Status

### **3. References Between Classes**
- **Student** → **Department** (Many-to-One)
- **Professor** → **Department** (Many-to-One)
- **Staff** → **Department** (Many-to-One)
- **Course** → **Department** (Many-to-One)
- **Course** → **Professor** (Many-to-One)
- **Enrollment** → **Student** (Many-to-One)
- **Enrollment** → **Course** (Many-to-One)

### **4. Built-in Objects**
- **Date**: BirthDate, HireDate, FoundedYear, EnrollmentDate
- **String**: Various text fields with constraints
- **Integer**: Credits, FoundedYear
- **Float**: GPA
- **Decimal**: Salary, Budget

### **5. Collections**
- **Course.Prerequisites**: `%List<String>` - List of prerequisite course IDs
- **Course.Tags**: `Array<String>` - Array of course tags (Programming, Beginner, Core)

### **6. Streams**
- **CharacterStream**:
  - `Student.Bio` - Student biography
  - `Staff.Resume` - Staff member resume
  - `Course.Syllabus` - Course syllabus content
- **BinaryStream**:
  - `Student.Photo` - Student photo
  - `Department.Logo` - Department logo

### **7. One-Many and Parent-Child Relationships**
- **Department** (Parent) ← **Student**, **Professor**, **Staff**, **Course** (Children)
- **Student** (Parent) ← **Enrollment** (Children)
- **Course** (Parent) ← **Enrollment** (Children)
- **Professor** (Parent) ← **Course** (Children)

### **8. Required Properties**
- **Department.DepartmentID**: Required
- **Department.Name**: Required
- **Course.CourseID**: Required
- **Course.Title**: Required
- **Student.StudentID**: Required
- **Professor.ProfessorID**: Required
- **Staff.StaffID**: Required
- **Person.Name**: Required
- **Person.Email**: Required
- **Enrollment.EnrollmentID**: Required

### **9. Unique Properties**
- **Department.DepartmentID**: Unique
- **Course.CourseID**: Unique
- **Student.StudentID**: Unique
- **Professor.ProfessorID**: Unique
- **Staff.StaffID**: Unique
- **Enrollment.EnrollmentID**: Unique

### **10. Value Constraints**
- **Department.Budget**: MinVal=0, MaxVal=1000000
- **Course.Credits**: MinVal=1, MaxVal=6
- **Department.Name**: MinLen=3, MaxLen=50
- **Course.Title**: MinLen=5, MaxLen=100

---

## 📁 **Implementation Files**

### **Core Classes**
- `src/Person.cls` - Abstract base class
- `src/Department.cls` - Department with constraints and relationships
- `src/Student.cls` - Student with streams and GPA calculation
- `src/Professor.cls` - Professor with salary and specialization
- `src/Staff.cls` - Staff with resume stream and years of service
- `src/Course.cls` - Course with prerequisites list and tags array
- `src/Enrollment.cls` - Enrollment linking students and courses

### **Documentation**
- `UniversitySystem-ClassDiagram.md` - Visual class diagram
- `UniversitySystem-Documentation.md` - Complete documentation

---

## 🎯 **Key Features Demonstrated**

### **1. Inheritance Hierarchy**
- Abstract `Person` class with common properties
- Three concrete subclasses with specific functionality
- Method overriding (`GetFullName()`)

### **2. Complex Relationships**
- Multiple one-to-many relationships
- Bidirectional relationships with inverse properties
- Self-referencing capabilities

### **3. Data Validation**
- Required fields prevent null values
- Unique constraints prevent duplicates
- Length and value constraints ensure data quality

### **4. Advanced Data Types**
- Streams for large text/binary data
- Lists and arrays for collections
- Proper use of built-in IRIS data types

### **5. Business Logic**
- GPA calculation methods
- Enrollment management
- Department statistics
- Grade point calculations

---

## 🚀 **Educational Value**

This class design demonstrates:

- **Object-Oriented Principles**: Inheritance, encapsulation, polymorphism
- **Data Modeling**: Proper entity relationships and constraints
- **IRIS ObjectScript**: Advanced language features and best practices
- **Real-World Application**: Meaningful business context for learning
- **Software Engineering**: Professional class design patterns

---

## ✅ **Conclusion**

Lab 3 successfully demonstrates comprehensive ObjectScript class design with all required features:

- ✅ **Inheritance** from abstract class implemented
- ✅ **Single literal properties** defined across all classes
- ✅ **References** between classes established
- ✅ **Built-in objects** utilized appropriately
- ✅ **Collections** (lists and arrays) implemented
- ✅ **Streams** (character and binary) included
- ✅ **Relationships** (one-many, parent-child) established
- ✅ **Required properties** enforced
- ✅ **Unique constraints** applied
- ✅ **Value constraints** implemented with realistic limits

The University Management System provides a realistic, educational context that demonstrates mastery of InterSystems IRIS ObjectScript object-oriented programming concepts.

---

**Lab 3 Status: ✅ COMPLETED SUCCESSFULLY**