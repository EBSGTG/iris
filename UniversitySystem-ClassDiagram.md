# University Management System - Class Diagram

## Class Structure Overview

```
                    ┌─────────────────────────────────┐
                    │         Person                  │ (Abstract)
                    │                                 │
                    │ - Name: String                  │
                    │ - BirthDate: Date               │
                    │ - Email: String                 │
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
        │ - DepartmentID: String (Required, Unique)               │
        │ - Name: String (Required, MinLen:3, MaxLen:50)          │
        │ - Budget: Decimal (MinVal:0, MaxVal:1000000)           │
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
        │ - CourseID: String (Required, Unique)                   │
        │ - Title: String (Required, MinLen:5, MaxLen:100)       │
        │ - Credits: Integer (MinVal:1, MaxVal:6)                │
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

## Relationships Summary

### Inheritance
- **Person** (Abstract) ← **Student**, **Professor**, **Staff**

### Single Literal Properties
- **Student**: StudentID, GPA, Credits
- **Professor**: ProfessorID, Salary, Specialization
- **Staff**: StaffID, Position, HireDate
- **Department**: DepartmentID, Name, Budget, FoundedYear, Description
- **Course**: CourseID, Title, Credits, Description
- **Enrollment**: EnrollmentID, Semester, Grade, EnrollmentDate, Status

### References (One-to-One/One-to-Many)
- **Student** → **Department** (Many-to-One)
- **Professor** → **Department** (Many-to-One)
- **Staff** → **Department** (Many-to-One)
- **Course** → **Department** (Many-to-One)
- **Enrollment** → **Student** (Many-to-One)
- **Enrollment** → **Course** (Many-to-One)
- **Course** → **Professor** (Many-to-One)

### Built-in Objects
- **Date**: BirthDate, HireDate, FoundedYear, EnrollmentDate
- **String**: Various text fields
- **Integer**: Credits, FoundedYear
- **Float**: GPA
- **Decimal**: Salary, Budget

### Collections
- **List<String>**: Course.Prerequisites
- **Array<String>**: Course.Tags

### Streams
- **CharacterStream**: Student.Bio, Staff.Resume, Course.Syllabus
- **BinaryStream**: Student.Photo, Department.Logo

### Parent-Child Relationships
- **Department** (Parent) ← **Student**, **Professor**, **Staff**, **Course** (Children)
- **Student** (Parent) ← **Enrollment** (Children)
- **Course** (Parent) ← **Enrollment** (Children)

### Constraints
- **Required**: DepartmentID, Name, CourseID, Title
- **Unique**: DepartmentID, CourseID
- **MinLen/MaxLen**: Department.Name (3-50), Course.Title (5-100)
- **MinVal/MaxVal**: Department.Budget (0-1000000), Course.Credits (1-6)
