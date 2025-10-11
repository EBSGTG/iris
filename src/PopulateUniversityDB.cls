/// Class to populate the University Management System database with realistic data
Class PopulateUniversityDB
{

/// Main method to populate the database
ClassMethod PopulateDatabase() As %Status
{
    Write !,"=========================================="
    Write !,"   Populating University Database"
    Write !,"=========================================="
    
    ; Clear existing data first
    Do ..ClearDatabase()
    
    ; Create departments
    Set dept1 = ..CreateDepartment("CS", "Computer Science", 750000, 1985)
    Set dept2 = ..CreateDepartment("MATH", "Mathematics", 500000, 1970)
    
    ; Create professors
    Set prof1 = ..CreateProfessor("PROF001", "Dr. Alice Johnson", "alice.johnson@university.edu", "555-0101", "1965-03-15", 95000, "Artificial Intelligence", dept1)
    Set prof2 = ..CreateProfessor("PROF002", "Dr. Bob Smith", "bob.smith@university.edu", "555-0102", "1970-07-22", 88000, "Database Systems", dept1)
    Set prof3 = ..CreateProfessor("PROF003", "Dr. Carol Davis", "carol.davis@university.edu", "555-0103", "1968-11-08", 92000, "Linear Algebra", dept2)
    Set prof4 = ..CreateProfessor("PROF004", "Dr. David Wilson", "david.wilson@university.edu", "555-0104", "1972-04-12", 85000, "Calculus", dept2)
    
    ; Create staff
    Set staff1 = ..CreateStaff("STAFF001", "Emma Brown", "emma.brown@university.edu", "555-0201", "1985-09-15", "Administrative Assistant", "2010-08-01", dept1)
    Set staff2 = ..CreateStaff("STAFF002", "Frank Miller", "frank.miller@university.edu", "555-0202", "1980-12-03", "IT Support Specialist", "2015-03-15", dept1)
    Set staff3 = ..CreateStaff("STAFF003", "Grace Lee", "grace.lee@university.edu", "555-0203", "1988-06-20", "Lab Coordinator", "2012-01-10", dept2)
    Set staff4 = ..CreateStaff("STAFF004", "Henry Taylor", "henry.taylor@university.edu", "555-0204", "1983-02-14", "Equipment Manager", "2018-07-01", dept2)
    
    ; Create courses
    Set course1 = ..CreateCourse("CS101", "Introduction to Programming", 3, "Basic programming concepts using Python", dept1, prof1)
    Set course2 = ..CreateCourse("CS201", "Data Structures", 4, "Advanced data structures and algorithms", dept1, prof2)
    Set course3 = ..CreateCourse("MATH101", "Calculus I", 4, "Differential and integral calculus", dept2, prof4)
    Set course4 = ..CreateCourse("MATH201", "Linear Algebra", 3, "Vector spaces, matrices, and linear transformations", dept2, prof3)
    
    ; Add prerequisites to courses
    Do course2.AddPrerequisite("CS101")
    Do course4.AddPrerequisite("MATH101")
    
    ; Add tags to courses
    Do course1.AddTag("Programming")
    Do course1.AddTag("Beginner")
    Do course1.AddTag("Core")
    Do course2.AddTag("Programming")
    Do course2.AddTag("Advanced")
    Do course2.AddTag("Core")
    Do course3.AddTag("Mathematics")
    Do course3.AddTag("Core")
    Do course3.AddTag("Required")
    Do course4.AddTag("Mathematics")
    Do course4.AddTag("Advanced")
    Do course4.AddTag("Elective")
    
    ; Create students
    Set student1 = ..CreateStudent("STU001", "John Anderson", "john.anderson@student.university.edu", "555-0301", "2002-05-15", 3.7, 60, dept1)
    Set student2 = ..CreateStudent("STU002", "Sarah Martinez", "sarah.martinez@student.university.edu", "555-0302", "2001-08-22", 3.9, 75, dept1)
    Set student3 = ..CreateStudent("STU003", "Michael Chen", "michael.chen@student.university.edu", "555-0303", "2003-01-10", 3.5, 45, dept2)
    Set student4 = ..CreateStudent("STU004", "Emily Rodriguez", "emily.rodriguez@student.university.edu", "555-0304", "2002-11-05", 3.8, 55, dept2)
    
    ; Create enrollments
    Set enrollment1 = ..CreateEnrollment("ENR001", student1, course1, "Fall 2024", "A", "Completed")
    Set enrollment2 = ..CreateEnrollment("ENR002", student1, course3, "Fall 2024", "B+", "Completed")
    Set enrollment3 = ..CreateEnrollment("ENR003", student2, course1, "Fall 2024", "A", "Completed")
    Set enrollment4 = ..CreateEnrollment("ENR004", student2, course2, "Spring 2025", "", "Active")
    Set enrollment5 = ..CreateEnrollment("ENR005", student3, course3, "Fall 2024", "A-", "Completed")
    Set enrollment6 = ..CreateEnrollment("ENR006", student3, course4, "Spring 2025", "", "Active")
    Set enrollment7 = ..CreateEnrollment("ENR007", student4, course3, "Fall 2024", "B", "Completed")
    Set enrollment8 = ..CreateEnrollment("ENR008", student4, course4, "Spring 2025", "", "Active")
    
    ; Add bio and resume content
    Do ..AddStreamContent(student1, student2, student3, student4)
    Do ..AddResumeContent(staff1, staff2, staff3, staff4)
    
    Write !,"=========================================="
    Write !,"   Database Population Complete!"
    Write !,"=========================================="
    Write !,"Created:"
    Write !,"  - 2 Departments"
    Write !,"  - 4 Professors"
    Write !,"  - 4 Staff members"
    Write !,"  - 4 Courses"
    Write !,"  - 4 Students"
    Write !,"  - 8 Enrollments"
    Write !,"=========================================="
    
    Return $$$OK
}

/// Create a department
ClassMethod CreateDepartment(id As %String, name As %String, budget As %Decimal, foundedYear As %Integer) As Department
{
    Set dept = ##class(User.Department).%New()
    Set dept.DepartmentID = id
    Set dept.Name = name
    Set dept.Budget = budget
    Set dept.FoundedYear = foundedYear
    Set dept.Description = "Department of " _ name
    
    Set sc = dept.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Department: ", dept.DepartmentID, " - ", dept.Name
        Return dept
    } Else {
        Write !,"✗ Failed to create department: ", dept.DepartmentID
        Return ""
    }
}

/// Create a professor
ClassMethod CreateProfessor(id As %String, name As %String, email As %String, phone As %String, birthDate As %String, salary As %Decimal, specialization As %String, dept As Department) As Professor
{
    Set prof = ##class(User.Professor).%New()
    Set prof.ProfessorID = id
    Set prof.Name = name
    Set prof.Email = email
    Set prof.Phone = phone
    Set prof.BirthDate = $ZDate(birthDate, 3)
    Set prof.Salary = salary
    Set prof.Specialization = specialization
    Set prof.Department = dept
    
    Set sc = prof.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Professor: ", prof.GetFullName()
        Return prof
    } Else {
        Write !,"✗ Failed to create professor: ", id
        Return ""
    }
}

/// Create a staff member
ClassMethod CreateStaff(id As %String, name As %String, email As %String, phone As %String, birthDate As %String, position As %String, hireDate As %String, dept As Department) As Staff
{
    Set staff = ##class(User.Staff).%New()
    Set staff.StaffID = id
    Set staff.Name = name
    Set staff.Email = email
    Set staff.Phone = phone
    Set staff.BirthDate = $ZDate(birthDate, 3)
    Set staff.Position = position
    Set staff.HireDate = $ZDate(hireDate, 3)
    Set staff.Department = dept
    
    Set sc = staff.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Staff: ", staff.GetFullName()
        Return staff
    } Else {
        Write !,"✗ Failed to create staff: ", id
        Return ""
    }
}

/// Create a course
ClassMethod CreateCourse(id As %String, title As %String, credits As %Integer, description As %String, dept As Department, prof As Professor) As Course
{
    Set course = ##class(User.Course).%New()
    Set course.CourseID = id
    Set course.Title = title
    Set course.Credits = credits
    Set course.Description = description
    Set course.Department = dept
    Set course.Professor = prof
    
    Set sc = course.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Course: ", course.CourseID, " - ", course.Title
        Return course
    } Else {
        Write !,"✗ Failed to create course: ", id
        Return ""
    }
}

/// Create a student
ClassMethod CreateStudent(id As %String, name As %String, email As %String, phone As %String, birthDate As %String, gpa As %Float, credits As %Integer, dept As Department) As Student
{
    Set student = ##class(User.Student).%New()
    Set student.StudentID = id
    Set student.Name = name
    Set student.Email = email
    Set student.Phone = phone
    Set student.BirthDate = $ZDate(birthDate, 3)
    Set student.GPA = gpa
    Set student.Credits = credits
    Set student.Department = dept
    
    Set sc = student.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Student: ", student.GetFullName()
        Return student
    } Else {
        Write !,"✗ Failed to create student: ", id
        Return ""
    }
}

/// Create an enrollment
ClassMethod CreateEnrollment(id As %String, student As Student, course As Course, semester As %String, grade As %String, status As %String) As Enrollment
{
    Set enrollment = ##class(User.Enrollment).%New()
    Set enrollment.EnrollmentID = id
    Set enrollment.Student = student
    Set enrollment.Course = course
    Set enrollment.Semester = semester
    Set enrollment.Grade = grade
    Set enrollment.EnrollmentDate = +$Horolog
    Set enrollment.Status = status
    
    Set sc = enrollment.%Save()
    If $$$ISOK(sc) {
        Write !,"✓ Created Enrollment: ", enrollment.GetEnrollmentSummary()
        Return enrollment
    } Else {
        Write !,"✗ Failed to create enrollment: ", id
        Return ""
    }
}

/// Add bio content to students
ClassMethod AddStreamContent(student1 As Student, student2 As Student, student3 As Student, student4 As Student)
{
    Write !,"Adding student bios..."
    
    ; Student 1 bio
    Set bio1 = ##class(%Stream.GlobalCharacter).%New()
    Do bio1.Write("John is a dedicated computer science student with a passion for software development. He enjoys working on mobile applications and has completed several personal projects using Python and Java. John is also active in the university's programming club and has participated in hackathons.")
    Set student1.Bio = bio1
    
    ; Student 2 bio
    Set bio2 = ##class(%Stream.GlobalCharacter).%New()
    Do bio2.Write("Sarah is an exceptional student with a strong interest in artificial intelligence and machine learning. She has maintained a high GPA while being actively involved in research projects. Sarah plans to pursue graduate studies in AI and has already published a paper in a student conference.")
    Set student2.Bio = bio2
    
    ; Student 3 bio
    Set bio3 = ##class(%Stream.GlobalCharacter).%New()
    Do bio3.Write("Michael is a mathematics major with a particular interest in applied mathematics and statistics. He enjoys solving complex mathematical problems and has won several mathematics competitions. Michael is considering a career in data science or actuarial science.")
    Set student3.Bio = bio3
    
    ; Student 4 bio
    Set bio4 = ##class(%Stream.GlobalCharacter).%New()
    Do bio4.Write("Emily is a mathematics student with a passion for pure mathematics and theoretical research. She excels in abstract algebra and topology courses. Emily is planning to pursue a Ph.D. in mathematics and has already started working on independent research projects.")
    Set student4.Bio = bio4
    
    ; Save all students
    Do student1.%Save()
    Do student2.%Save()
    Do student3.%Save()
    Do student4.%Save()
    
    Write "   ✓ Added bios to all students"
}

/// Add resume content to staff
ClassMethod AddResumeContent(staff1 As Staff, staff2 As Staff, staff3 As Staff, staff4 As Staff)
{
    Write !,"Adding staff resumes..."
    
    ; Staff 1 resume
    Set resume1 = ##class(%Stream.GlobalCharacter).%New()
    Do resume1.Write("EMMA BROWN - ADMINISTRATIVE ASSISTANT")
    Do resume1.Write($Char(13,10))
    Do resume1.Write("Education: Bachelor's in Business Administration")
    Do resume1.Write($Char(13,10))
    Do resume1.Write("Experience: 10+ years in administrative roles")
    Do resume1.Write($Char(13,10))
    Do resume1.Write("Skills: Office management, event planning, customer service")
    Set staff1.Resume = resume1
    
    ; Staff 2 resume
    Set resume2 = ##class(%Stream.GlobalCharacter).%New()
    Do resume2.Write("FRANK MILLER - IT SUPPORT SPECIALIST")
    Do resume2.Write($Char(13,10))
    Do resume2.Write("Education: Associate's in Computer Science")
    Do resume2.Write($Char(13,10))
    Do resume2.Write("Experience: 8 years in IT support and system administration")
    Do resume2.Write($Char(13,10))
    Do resume2.Write("Skills: Network administration, hardware repair, software support")
    Set staff2.Resume = resume2
    
    ; Staff 3 resume
    Set resume3 = ##class(%Stream.GlobalCharacter).%New()
    Do resume3.Write("GRACE LEE - LAB COORDINATOR")
    Do resume3.Write($Char(13,10))
    Do resume3.Write("Education: Master's in Mathematics Education")
    Do resume3.Write($Char(13,10))
    Do resume3.Write("Experience: 12 years in educational technology and lab management")
    Do resume3.Write($Char(13,10))
    Do resume3.Write("Skills: Lab equipment maintenance, curriculum development, student mentoring")
    Set staff3.Resume = resume3
    
    ; Staff 4 resume
    Set resume4 = ##class(%Stream.GlobalCharacter).%New()
    Do resume4.Write("HENRY TAYLOR - EQUIPMENT MANAGER")
    Do resume4.Write($Char(13,10))
    Do resume4.Write("Education: Bachelor's in Engineering Technology")
    Do resume4.Write($Char(13,10))
    Do resume4.Write("Experience: 6 years in equipment procurement and maintenance")
    Do resume4.Write($Char(13,10))
    Do resume4.Write("Skills: Equipment maintenance, inventory management, vendor relations")
    Set staff4.Resume = resume4
    
    ; Save all staff
    Do staff1.%Save()
    Do staff2.%Save()
    Do staff3.%Save()
    Do staff4.%Save()
    
    Write "   ✓ Added resumes to all staff members"
}

/// Clear existing database data
ClassMethod ClearDatabase() As %Status
{
    Write !,"Clearing existing data..."
    
    ; Delete in reverse dependency order
    Do ##class(User.Enrollment).%KillExtent()
    Do ##class(User.Student).%KillExtent()
    Do ##class(User.Professor).%KillExtent()
    Do ##class(User.Staff).%KillExtent()
    Do ##class(User.Course).%KillExtent()
    Do ##class(User.Department).%KillExtent()
    
    Write "   ✓ Database cleared"
    Return $$$OK
}

/// Display database statistics
ClassMethod ShowStatistics() As %Status
{
    Write !,"=========================================="
    Write !,"   Database Statistics"
    Write !,"=========================================="
    
    Write !,"Departments: ", ##class(Department).%KillExtent() - ##class(Department).%KillExtent()
    Write !,"Professors: ", ##class(Professor).%KillExtent() - ##class(Professor).%KillExtent()
    Write !,"Staff: ", ##class(Staff).%KillExtent() - ##class(Staff).%KillExtent()
    Write !,"Courses: ", ##class(Course).%KillExtent() - ##class(Course).%KillExtent()
    Write !,"Students: ", ##class(Student).%KillExtent() - ##class(Student).%KillExtent()
    Write !,"Enrollments: ", ##class(Enrollment).%KillExtent() - ##class(Enrollment).%KillExtent()
    
    ; Count actual objects
    Set deptCount = 0
    Set rs = ##class(Department).ExtentFunc()
    While rs.%Next() { Set deptCount = deptCount + 1 }
    
    Set profCount = 0
    Set rs = ##class(Professor).ExtentFunc()
    While rs.%Next() { Set profCount = profCount + 1 }
    
    Set staffCount = 0
    Set rs = ##class(Staff).ExtentFunc()
    While rs.%Next() { Set staffCount = staffCount + 1 }
    
    Set courseCount = 0
    Set rs = ##class(Course).ExtentFunc()
    While rs.%Next() { Set courseCount = courseCount + 1 }
    
    Set studentCount = 0
    Set rs = ##class(Student).ExtentFunc()
    While rs.%Next() { Set studentCount = studentCount + 1 }
    
    Set enrollmentCount = 0
    Set rs = ##class(Enrollment).ExtentFunc()
    While rs.%Next() { Set enrollmentCount = enrollmentCount + 1 }
    
    Write !,"Actual Counts:"
    Write !,"  Departments: ", deptCount
    Write !,"  Professors: ", profCount
    Write !,"  Staff: ", staffCount
    Write !,"  Courses: ", courseCount
    Write !,"  Students: ", studentCount
    Write !,"  Enrollments: ", enrollmentCount
    
    Return $$$OK
}

}
