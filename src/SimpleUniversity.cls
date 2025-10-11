/// Simplified University Management System for demonstration
Class SimpleUniversity
{

/// Create and populate the university database
ClassMethod CreateUniversityData() As %Status
{
    Write !,"=========================================="
    Write !,"   Creating University Database"
    Write !,"=========================================="
    
    ; Create departments using globals
    Set ^Department("CS") = "Computer Science"
    Set ^Department("CS","Budget") = 750000
    Set ^Department("CS","Founded") = 1985
    
    Set ^Department("MATH") = "Mathematics"
    Set ^Department("MATH","Budget") = 500000
    Set ^Department("MATH","Founded") = 1970
    
    ; Create professors
    Set ^Professor("PROF001") = "Dr. Alice Johnson"
    Set ^Professor("PROF001","Email") = "alice.johnson@university.edu"
    Set ^Professor("PROF001","Department") = "CS"
    Set ^Professor("PROF001","Salary") = 95000
    Set ^Professor("PROF001","Specialization") = "Artificial Intelligence"
    
    Set ^Professor("PROF002") = "Dr. Bob Smith"
    Set ^Professor("PROF002","Email") = "bob.smith@university.edu"
    Set ^Professor("PROF002","Department") = "CS"
    Set ^Professor("PROF002","Salary") = 88000
    Set ^Professor("PROF002","Specialization") = "Database Systems"
    
    Set ^Professor("PROF003") = "Dr. Carol Davis"
    Set ^Professor("PROF003","Email") = "carol.davis@university.edu"
    Set ^Professor("PROF003","Department") = "MATH"
    Set ^Professor("PROF003","Salary") = 92000
    Set ^Professor("PROF003","Specialization") = "Linear Algebra"
    
    Set ^Professor("PROF004") = "Dr. David Wilson"
    Set ^Professor("PROF004","Email") = "david.wilson@university.edu"
    Set ^Professor("PROF004","Department") = "MATH"
    Set ^Professor("PROF004","Salary") = 85000
    Set ^Professor("PROF004","Specialization") = "Calculus"
    
    ; Create staff
    Set ^Staff("STAFF001") = "Emma Brown"
    Set ^Staff("STAFF001","Email") = "emma.brown@university.edu"
    Set ^Staff("STAFF001","Department") = "CS"
    Set ^Staff("STAFF001","Position") = "Administrative Assistant"
    Set ^Staff("STAFF001","HireDate") = "2010-08-01"
    
    Set ^Staff("STAFF002") = "Frank Miller"
    Set ^Staff("STAFF002","Email") = "frank.miller@university.edu"
    Set ^Staff("STAFF002","Department") = "CS"
    Set ^Staff("STAFF002","Position") = "IT Support Specialist"
    Set ^Staff("STAFF002","HireDate") = "2015-03-15"
    
    Set ^Staff("STAFF003") = "Grace Lee"
    Set ^Staff("STAFF003","Email") = "grace.lee@university.edu"
    Set ^Staff("STAFF003","Department") = "MATH"
    Set ^Staff("STAFF003","Position") = "Lab Coordinator"
    Set ^Staff("STAFF003","HireDate") = "2012-01-10"
    
    Set ^Staff("STAFF004") = "Henry Taylor"
    Set ^Staff("STAFF004","Email") = "henry.taylor@university.edu"
    Set ^Staff("STAFF004","Department") = "MATH"
    Set ^Staff("STAFF004","Position") = "Equipment Manager"
    Set ^Staff("STAFF004","HireDate") = "2018-07-01"
    
    ; Create courses
    Set ^Course("CS101") = "Introduction to Programming"
    Set ^Course("CS101","Credits") = 3
    Set ^Course("CS101","Department") = "CS"
    Set ^Course("CS101","Professor") = "PROF001"
    Set ^Course("CS101","Description") = "Basic programming concepts using Python"
    
    Set ^Course("CS201") = "Data Structures"
    Set ^Course("CS201","Credits") = 4
    Set ^Course("CS201","Department") = "CS"
    Set ^Course("CS201","Professor") = "PROF002"
    Set ^Course("CS201","Description") = "Advanced data structures and algorithms"
    
    Set ^Course("MATH101") = "Calculus I"
    Set ^Course("MATH101","Credits") = 4
    Set ^Course("MATH101","Department") = "MATH"
    Set ^Course("MATH101","Professor") = "PROF004"
    Set ^Course("MATH101","Description") = "Differential and integral calculus"
    
    Set ^Course("MATH201") = "Linear Algebra"
    Set ^Course("MATH201","Credits") = 3
    Set ^Course("MATH201","Department") = "MATH"
    Set ^Course("MATH201","Professor") = "PROF003"
    Set ^Course("MATH201","Description") = "Vector spaces, matrices, and linear transformations"
    
    ; Create students
    Set ^Student("STU001") = "John Anderson"
    Set ^Student("STU001","Email") = "john.anderson@student.university.edu"
    Set ^Student("STU001","Department") = "CS"
    Set ^Student("STU001","GPA") = 3.7
    Set ^Student("STU001","Credits") = 60
    
    Set ^Student("STU002") = "Sarah Martinez"
    Set ^Student("STU002","Email") = "sarah.martinez@student.university.edu"
    Set ^Student("STU002","Department") = "CS"
    Set ^Student("STU002","GPA") = 3.9
    Set ^Student("STU002","Credits") = 75
    
    Set ^Student("STU003") = "Michael Chen"
    Set ^Student("STU003","Email") = "michael.chen@student.university.edu"
    Set ^Student("STU003","Department") = "MATH"
    Set ^Student("STU003","GPA") = 3.5
    Set ^Student("STU003","Credits") = 45
    
    Set ^Student("STU004") = "Emily Rodriguez"
    Set ^Student("STU004","Email") = "emily.rodriguez@student.university.edu"
    Set ^Student("STU004","Department") = "MATH"
    Set ^Student("STU004","GPA") = 3.8
    Set ^Student("STU004","Credits") = 55
    
    ; Create enrollments
    Set ^Enrollment("ENR001") = "STU001"
    Set ^Enrollment("ENR001","Course") = "CS101"
    Set ^Enrollment("ENR001","Semester") = "Fall 2024"
    Set ^Enrollment("ENR001","Grade") = "A"
    Set ^Enrollment("ENR001","Status") = "Completed"
    
    Set ^Enrollment("ENR002") = "STU001"
    Set ^Enrollment("ENR002","Course") = "MATH101"
    Set ^Enrollment("ENR002","Semester") = "Fall 2024"
    Set ^Enrollment("ENR002","Grade") = "B+"
    Set ^Enrollment("ENR002","Status") = "Completed"
    
    Set ^Enrollment("ENR003") = "STU002"
    Set ^Enrollment("ENR003","Course") = "CS101"
    Set ^Enrollment("ENR003","Semester") = "Fall 2024"
    Set ^Enrollment("ENR003","Grade") = "A"
    Set ^Enrollment("ENR003","Status") = "Completed"
    
    Set ^Enrollment("ENR004") = "STU002"
    Set ^Enrollment("ENR004","Course") = "CS201"
    Set ^Enrollment("ENR004","Semester") = "Spring 2025"
    Set ^Enrollment("ENR004","Grade") = ""
    Set ^Enrollment("ENR004","Status") = "Active"
    
    Set ^Enrollment("ENR005") = "STU003"
    Set ^Enrollment("ENR005","Course") = "MATH101"
    Set ^Enrollment("ENR005","Semester") = "Fall 2024"
    Set ^Enrollment("ENR005","Grade") = "A-"
    Set ^Enrollment("ENR005","Status") = "Completed"
    
    Set ^Enrollment("ENR006") = "STU003"
    Set ^Enrollment("ENR006","Course") = "MATH201"
    Set ^Enrollment("ENR006","Semester") = "Spring 2025"
    Set ^Enrollment("ENR006","Grade") = ""
    Set ^Enrollment("ENR006","Status") = "Active"
    
    Set ^Enrollment("ENR007") = "STU004"
    Set ^Enrollment("ENR007","Course") = "MATH101"
    Set ^Enrollment("ENR007","Semester") = "Fall 2024"
    Set ^Enrollment("ENR007","Grade") = "B"
    Set ^Enrollment("ENR007","Status") = "Completed"
    
    Set ^Enrollment("ENR008") = "STU004"
    Set ^Enrollment("ENR008","Course") = "MATH201"
    Set ^Enrollment("ENR008","Semester") = "Spring 2025"
    Set ^Enrollment("ENR008","Grade") = ""
    Set ^Enrollment("ENR008","Status") = "Active"
    
    Write !,"✓ Created 2 Departments"
    Write !,"✓ Created 4 Professors"
    Write !,"✓ Created 4 Staff members"
    Write !,"✓ Created 4 Courses"
    Write !,"✓ Created 4 Students"
    Write !,"✓ Created 8 Enrollments"
    
    Write !,"=========================================="
    Write !,"   University Database Created!"
    Write !,"=========================================="
    
    Return $$$OK
}

/// Display the university data
ClassMethod DisplayUniversityData() As %Status
{
    Write !,"=========================================="
    Write !,"   University Database Contents"
    Write !,"=========================================="
    
    ; Display departments
    Write !,!,"DEPARTMENTS:"
    Set dept = ""
    For {
        Set dept = $Order(^Department(dept))
        Quit:dept=""
        Write !,"  ",dept,": ",^Department(dept)
        Write !,"    Budget: $",^Department(dept,"Budget")
        Write !,"    Founded: ",^Department(dept,"Founded")
    }
    
    ; Display professors
    Write !,!,"PROFESSORS:"
    Set prof = ""
    For {
        Set prof = $Order(^Professor(prof))
        Quit:prof=""
        Write !,"  ",prof,": ",^Professor(prof)
        Write !,"    Email: ",^Professor(prof,"Email")
        Write !,"    Department: ",^Professor(prof,"Department")
        Write !,"    Salary: $",^Professor(prof,"Salary")
        Write !,"    Specialization: ",^Professor(prof,"Specialization")
    }
    
    ; Display staff
    Write !,!,"STAFF:"
    Set staff = ""
    For {
        Set staff = $Order(^Staff(staff))
        Quit:staff=""
        Write !,"  ",staff,": ",^Staff(staff)
        Write !,"    Email: ",^Staff(staff,"Email")
        Write !,"    Department: ",^Staff(staff,"Department")
        Write !,"    Position: ",^Staff(staff,"Position")
        Write !,"    Hire Date: ",^Staff(staff,"HireDate")
    }
    
    ; Display courses
    Write !,!,"COURSES:"
    Set course = ""
    For {
        Set course = $Order(^Course(course))
        Quit:course=""
        Write !,"  ",course,": ",^Course(course)
        Write !,"    Credits: ",^Course(course,"Credits")
        Write !,"    Department: ",^Course(course,"Department")
        Write !,"    Professor: ",^Professor(^Course(course,"Professor"))
        Write !,"    Description: ",^Course(course,"Description")
    }
    
    ; Display students
    Write !,!,"STUDENTS:"
    Set student = ""
    For {
        Set student = $Order(^Student(student))
        Quit:student=""
        Write !,"  ",student,": ",^Student(student)
        Write !,"    Email: ",^Student(student,"Email")
        Write !,"    Department: ",^Student(student,"Department")
        Write !,"    GPA: ",^Student(student,"GPA")
        Write !,"    Credits: ",^Student(student,"Credits")
    }
    
    ; Display enrollments
    Write !,!,"ENROLLMENTS:"
    Set enrollment = ""
    For {
        Set enrollment = $Order(^Enrollment(enrollment))
        Quit:enrollment=""
        Write !,"  ",enrollment,": ",^Student(^Enrollment(enrollment))," enrolled in ",^Course(^Enrollment(enrollment,"Course"))
        Write !,"    Semester: ",^Enrollment(enrollment,"Semester")
        Write !,"    Grade: ",^Enrollment(enrollment,"Grade")
        Write !,"    Status: ",^Enrollment(enrollment,"Status")
    }
    
    Return $$$OK
}

/// Clear the university data
ClassMethod ClearUniversityData() As %Status
{
    Write !,"Clearing university data..."
    Kill ^Department
    Kill ^Professor
    Kill ^Staff
    Kill ^Course
    Kill ^Student
    Kill ^Enrollment
    Write "✓ Data cleared"
    Return $$$OK
}

}
