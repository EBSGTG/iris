/// Demonstration class showing the University Management System
Class UniversityDemo
{

/// Main demonstration method
ClassMethod RunDemo() As %Status
{
    Write !,"=========================================="
    Write !,"   University Management System Demo"
    Write !,"=========================================="
    
    ; Create a department
    Set dept = ..CreateDepartment()
    If dept = "" {
        Write !,"Error creating department"
        Return $$$ERROR($$$GeneralError, "Failed to create department")
    }
    
    ; Create a professor
    Set prof = ..CreateProfessor(dept)
    If prof = "" {
        Write !,"Error creating professor"
        Return $$$ERROR($$$GeneralError, "Failed to create professor")
    }
    
    ; Create a course
    Set course = ..CreateCourse(dept, prof)
    If course = "" {
        Write !,"Error creating course"
        Return $$$ERROR($$$GeneralError, "Failed to create course")
    }
    
    ; Create a student
    Set student = ..CreateStudent(dept)
    If student = "" {
        Write !,"Error creating student"
        Return $$$ERROR($$$GeneralError, "Failed to create student")
    }
    
    ; Create an enrollment
    Set enrollment = ..CreateEnrollment(student, course)
    If enrollment = "" {
        Write !,"Error creating enrollment"
        Return $$$ERROR($$$GeneralError, "Failed to create enrollment")
    }
    
    ; Demonstrate relationships and methods
    Do ..DemonstrateRelationships(dept, prof, student, course, enrollment)
    
    Write !,"=========================================="
    Write !,"   Demo completed successfully!"
    Write !,"=========================================="
    
    Return $$$OK
}

/// Create a sample department
ClassMethod CreateDepartment() As Department
{
    Write !,"Creating Computer Science Department..."
    
    Set dept = ##class(Department).%New()
    Set dept.DepartmentID = "CS"
    Set dept.Name = "Computer Science"
    Set dept.Budget = 500000
    Set dept.FoundedYear = 1985
    Set dept.Description = "Department of Computer Science and Engineering"
    
    Set sc = dept.%Save()
    If $$$ISOK(sc) {
        Write "   ✓ Department created successfully"
        Write !,"   Department ID: ", dept.DepartmentID
        Write !,"   Name: ", dept.Name
        Write !,"   Budget: $", dept.Budget
        Write !,"   Founded: ", dept.FoundedYear
        Write !,"   Employee Count: ", dept.GetEmployeeCount()
        Return dept
    } Else {
        Write "   ✗ Failed to create department"
        Return ""
    }
}

/// Create a sample professor
ClassMethod CreateProfessor(dept As Department) As Professor
{
    Write !,"Creating Professor..."
    
    Set prof = ##class(Professor).%New()
    Set prof.ProfessorID = "PROF001"
    Set prof.Name = "Dr. Jane Smith"
    Set prof.Email = "jane.smith@university.edu"
    Set prof.Phone = "555-0101"
    Set prof.BirthDate = $ZDate("1965-03-15", 3)
    Set prof.Salary = 85000
    Set prof.Specialization = "Artificial Intelligence"
    Set prof.Department = dept
    
    Set sc = prof.%Save()
    If $$$ISOK(sc) {
        Write "   ✓ Professor created successfully"
        Write !,"   Professor: ", prof.GetFullName()
        Write !,"   Age: ", prof.GetAge(), " years"
        Write !,"   Specialization: ", prof.Specialization
        Write !,"   Salary: $", prof.Salary
        Return prof
    } Else {
        Write "   ✗ Failed to create professor"
        Return ""
    }
}

/// Create a sample course
ClassMethod CreateCourse(dept As Department, prof As Professor) As Course
{
    Write !,"Creating Course..."
    
    Set course = ##class(Course).%New()
    Set course.CourseID = "CS101"
    Set course.Title = "Introduction to Programming"
    Set course.Credits = 3
    Set course.Description = "Basic programming concepts and techniques"
    Set course.Department = dept
    Set course.Professor = prof
    
    ; Add prerequisites using list
    Do course.AddPrerequisite("MATH101")
    Do course.AddPrerequisite("CS100")
    
    ; Add tags using array
    Do course.AddTag("Programming")
    Do course.AddTag("Beginner")
    Do course.AddTag("Core")
    
    Set sc = course.%Save()
    If $$$ISOK(sc) {
        Write "   ✓ Course created successfully"
        Write !,"   Course: ", course.CourseID, " - ", course.Title
        Write !,"   Credits: ", course.Credits
        Write !,"   Prerequisites: ", course.GetPrerequisitesString()
        Write !,"   Professor: ", course.Professor.Name
        Return course
    } Else {
        Write "   ✗ Failed to create course"
        Return ""
    }
}

/// Create a sample student
ClassMethod CreateStudent(dept As Department) As Student
{
    Write !,"Creating Student..."
    
    Set student = ##class(Student).%New()
    Set student.StudentID = "STU001"
    Set student.Name = "John Doe"
    Set student.Email = "john.doe@student.university.edu"
    Set student.Phone = "555-0202"
    Set student.BirthDate = $ZDate("2000-08-20", 3)
    Set student.GPA = 3.5
    Set student.Credits = 45
    Set student.Department = dept
    
    ; Create a simple bio stream
    Set bio = ##class(%Stream.GlobalCharacter).%New()
    Do bio.Write("John is a dedicated computer science student with a passion for programming.")
    Set student.Bio = bio
    
    Set sc = student.%Save()
    If $$$ISOK(sc) {
        Write "   ✓ Student created successfully"
        Write !,"   Student: ", student.GetFullName()
        Write !,"   Age: ", student.GetAge(), " years"
        Write !,"   GPA: ", student.GPA
        Write !,"   Credits: ", student.Credits
        Return student
    } Else {
        Write "   ✗ Failed to create student"
        Return ""
    }
}

/// Create a sample enrollment
ClassMethod CreateEnrollment(student As Student, course As Course) As Enrollment
{
    Write !,"Creating Enrollment..."
    
    Set enrollment = ##class(Enrollment).%New()
    Set enrollment.EnrollmentID = "ENR001"
    Set enrollment.Student = student
    Set enrollment.Course = course
    Set enrollment.Semester = "Fall 2024"
    Set enrollment.EnrollmentDate = +$Horolog
    Set enrollment.Grade = "A"
    Set enrollment.Status = "Completed"
    
    Set sc = enrollment.%Save()
    If $$$ISOK(sc) {
        Write "   ✓ Enrollment created successfully"
        Write !,"   Enrollment: ", enrollment.GetEnrollmentSummary()
        Write !,"   GPA Points: ", enrollment.CalculateGPAPoints()
        Write !,"   Passed: ", enrollment.IsPassed()
        Return enrollment
    } Else {
        Write "   ✗ Failed to create enrollment"
        Return ""
    }
}

/// Demonstrate relationships and class features
ClassMethod DemonstrateRelationships(dept As Department, prof As Professor, student As Student, course As Course, enrollment As Enrollment)
{
    Write !,"=========================================="
    Write !,"   Demonstrating Class Features"
    Write !,"=========================================="
    
    ; Demonstrate inheritance
    Write !,"1. INHERITANCE:"
    Write !,"   Person (Abstract) ← Student, Professor"
    Write !,"   Student.GetFullName(): ", student.GetFullName()
    Write !,"   Professor.GetFullName(): ", prof.GetFullName()
    
    ; Demonstrate single literal properties
    Write !,!,"2. SINGLE LITERAL PROPERTIES:"
    Write !,"   Student.GPA: ", student.GPA
    Write !,"   Professor.Salary: $", prof.Salary
    Write !,"   Course.Credits: ", course.Credits
    
    ; Demonstrate references
    Write !,!,"3. REFERENCES:"
    Write !,"   Student.Department: ", student.Department.Name
    Write !,"   Course.Professor: ", course.Professor.Name
    Write !,"   Enrollment.Student: ", enrollment.Student.Name
    
    ; Demonstrate built-in objects
    Write !,!,"4. BUILT-IN OBJECTS:"
    Write !,"   Student.Age: ", student.GetAge(), " years"
    Write !,"   Professor.Age: ", prof.GetAge(), " years"
    Write !,"   Enrollment.Date: ", $ZDate(enrollment.EnrollmentDate, 3)
    
    ; Demonstrate collections
    Write !,!,"5. COLLECTIONS:"
    Write !,"   Course.Prerequisites (List): ", course.GetPrerequisitesString()
    Write !,"   Course.Tags (Array): "
    Set key = ""
    For {
        Set key = course.Tags.Next(key)
        Quit:key=""
        Write !,"     - ", course.Tags(key)
    }
    
    ; Demonstrate streams
    Write !,!,"6. STREAMS:"
    Write !,"   Student.Bio (CharacterStream): "
    Set bio = student.Bio
    Do bio.Rewind()
    While 'bio.AtEnd {
        Write bio.Read(50)
    }
    
    ; Demonstrate one-many relationships
    Write !,!,"7. ONE-MANY RELATIONSHIPS:"
    Write !,"   Department → Students: ", dept.Students.Count()
    Write !,"   Department → Professors: ", dept.Professors.Count()
    Write !,"   Department → Courses: ", dept.Courses.Count()
    Write !,"   Student → Enrollments: ", student.Enrollments.Count()
    
    ; Demonstrate constraints
    Write !,!,"8. CONSTRAINTS:"
    Write !,"   Required Properties:"
    Write !,"     - DepartmentID: ", dept.DepartmentID, " (Required, Unique)"
    Write !,"     - CourseID: ", course.CourseID, " (Required, Unique)"
    Write !,"   Length Constraints:"
    Write !,"     - Department.Name: ", $Length(dept.Name), " chars (3-50)"
    Write !,"     - Course.Title: ", $Length(course.Title), " chars (5-100)"
    Write !,"   Value Constraints:"
    Write !,"     - Department.Budget: $", dept.Budget, " (0-1,000,000)"
    Write !,"     - Course.Credits: ", course.Credits, " (1-6)"
}

/// Clean up demo data
ClassMethod CleanupDemo() As %Status
{
    Write !,"Cleaning up demo data..."
    
    ; Delete in reverse order to handle foreign key constraints
    Do ##class(Enrollment).%KillExtent()
    Do ##class(Student).%KillExtent()
    Do ##class(Professor).%KillExtent()
    Do ##class(Course).%KillExtent()
    Do ##class(Department).%KillExtent()
    
    Write "   ✓ Demo data cleaned up"
    Return $$$OK
}

}
