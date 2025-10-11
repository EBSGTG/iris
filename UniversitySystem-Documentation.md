# University Management System - Complete Class Design

## 📋 **Requirements Fulfilled**

### ✅ **1. Inheritance from Abstract Class**
- **`Person`** (Abstract base class)
  - Properties: Name, BirthDate, Email, Phone
  - Methods: GetAge(), GetFullName()
- **Inherited Classes**: `Student`, `Professor`, `Staff`
  - All inherit common person properties and methods
  - Each overrides `GetFullName()` for specific formatting

### ✅ **2. Single Literal Properties**
- **Student**: StudentID, GPA, Credits
- **Professor**: ProfessorID, Salary, Specialization  
- **Staff**: StaffID, Position, HireDate
- **Department**: DepartmentID, Name, Budget, FoundedYear, Description
- **Course**: CourseID, Title, Credits, Description
- **Enrollment**: EnrollmentID, Semester, Grade, EnrollmentDate, Status

### ✅ **3. References Between Classes**
- **Student** → **Department** (Many-to-One)
- **Professor** → **Department** (Many-to-One)
- **Staff** → **Department** (Many-to-One)
- **Course** → **Department** (Many-to-One)
- **Course** → **Professor** (Many-to-One)
- **Enrollment** → **Student** (Many-to-One)
- **Enrollment** → **Course** (Many-to-One)

### ✅ **4. Built-in Objects**
- **Date**: BirthDate, HireDate, FoundedYear, EnrollmentDate
- **String**: Various text fields with constraints
- **Integer**: Credits, FoundedYear
- **Float**: GPA
- **Decimal**: Salary, Budget

### ✅ **5. Collection-List and Collection-Array**
- **Course.Prerequisites**: `%List<String>` - List of prerequisite course IDs
- **Course.Tags**: `Array<String>` - Array of course tags (Programming, Beginner, Core)

### ✅ **6. Character and Binary Streams**
- **CharacterStream**:
  - `Student.Bio` - Student biography
  - `Staff.Resume` - Staff member resume
  - `Course.Syllabus` - Course syllabus content
- **BinaryStream**:
  - `Student.Photo` - Student photo
  - `Department.Logo` - Department logo

### ✅ **7. One-Many and Parent-Child Relationships**
- **Department** (Parent) ← **Student**, **Professor**, **Staff**, **Course** (Children)
- **Student** (Parent) ← **Enrollment** (Children)
- **Course** (Parent) ← **Enrollment** (Children)
- **Professor** (Parent) ← **Course** (Children)

### ✅ **8. Required Properties**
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

### ✅ **9. Unique Properties**
- **Department.DepartmentID**: Unique
- **Course.CourseID**: Unique
- **Student.StudentID**: Unique
- **Professor.ProfessorID**: Unique
- **Staff.StaffID**: Unique
- **Enrollment.EnrollmentID**: Unique

### ✅ **10. Value Constraints**
- **Department.Budget**: MinVal=0, MaxVal=1000000
- **Course.Credits**: MinVal=1, MaxVal=6
- **Department.Name**: MinLen=3, MaxLen=50
- **Course.Title**: MinLen=5, MaxLen=100

## 🏗️ **Class Architecture**

### **Abstract Base Class**
```objectscript
Person [Abstract]
├── Name: String [Required]
├── BirthDate: Date
├── Email: String [Required]
├── Phone: String
├── GetAge(): Integer
└── GetFullName(): String
```

### **Concrete Classes**
```objectscript
Student extends Person
├── StudentID: String [Required, Unique]
├── GPA: Float
├── Credits: Integer
├── Photo: BinaryStream
├── Bio: CharacterStream
├── Department: Department [Reference]
├── Enrollments: Enrollment [One-Many]
├── Enroll(): Boolean
└── CalculateGPA(): Float

Professor extends Person
├── ProfessorID: String [Required, Unique]
├── Salary: Decimal
├── Specialization: String
├── Department: Department [Reference]
├── Courses: Course [One-Many]
├── Teach(): Boolean
└── GetCourseCount(): Integer

Staff extends Person
├── StaffID: String [Required, Unique]
├── Position: String
├── HireDate: Date
├── Resume: CharacterStream
├── Department: Department [Reference]
├── Work(): Boolean
└── GetYearsOfService(): Integer

Department
├── DepartmentID: String [Required, Unique]
├── Name: String [Required, MinLen:3, MaxLen:50]
├── Budget: Decimal [MinVal:0, MaxVal:1000000]
├── FoundedYear: Integer
├── Description: String
├── Logo: BinaryStream
├── Students: Student [One-Many]
├── Professors: Professor [One-Many]
├── Staff: Staff [One-Many]
├── Courses: Course [One-Many]
├── CalculateBudget(): Decimal
└── GetEmployeeCount(): Integer

Course
├── CourseID: String [Required, Unique]
├── Title: String [Required, MinLen:5, MaxLen:100]
├── Credits: Integer [MinVal:1, MaxVal:6]
├── Description: String
├── Syllabus: CharacterStream
├── Prerequisites: List<String>
├── Tags: Array<String>
├── Department: Department [Reference]
├── Professor: Professor [Reference]
├── Enrollments: Enrollment [One-Many]
├── AddPrerequisite(): Boolean
├── GetEnrollmentCount(): Integer
└── AddTag(): Boolean

Enrollment
├── EnrollmentID: String [Required, Unique]
├── Semester: String
├── Grade: String
├── EnrollmentDate: Date
├── Status: String
├── Student: Student [Reference]
├── Course: Course [Reference]
├── CalculateGPAPoints(): Float
├── IsPassed(): Boolean
└── GetEnrollmentSummary(): String
```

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

## 🚀 **Usage Example**

```objectscript
// Load and run the demonstration
Do $System.OBJ.Load("/opt/irisbuild/src/UniversityDemo.cls","ck")
Do ##class(UniversityDemo).RunDemo()

// Clean up demo data
Do ##class(UniversityDemo).CleanupDemo()
```

This comprehensive class design demonstrates all required ObjectScript features while maintaining a realistic and meaningful business context for a university management system.
