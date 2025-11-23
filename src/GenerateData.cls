Class University.GenerateData Extends %RegisteredObject
{

/// Generate automatic test data for all classes
/// count - number of records to generate for each entity type
ClassMethod GenerateMockData(count As %Integer = 10) As %Status
{
        Set sc = $$$OK
        
        // Clear existing data first
        Do ..ClearAllTables()
        
        // Note: Phone is a %SerialObject, so it's embedded in Person objects
        // We'll create phones as needed when creating Person objects
        Write !, "Note: Phones are embedded in Person objects (SerialObject)", !
        
        // Generate Faculties
        Write !, "Generating Faculties..."
        Set phoneIndex = 1
        For i = 1:1:count {
                Set faculty = ##class(University.Faculty).%New()
                Set faculty.Name = "Faculty of " _ $Select(i#5=0:"Engineering", i#5=1:"Science", i#5=2:"Arts", i#5=3:"Medicine", 1:"Business") _ " " _ i
                
                // Create Dean
                Set dean = ##class(University.Professor).%New()
                Set dean.Name = "Dr. " _ $Select(i#3=0:"John", i#3=1:"Alice", 1:"Michael") _ " " _ $Select(i#2=0:"Smith", 1:"Johnson")
                Set dean.AcademicTitle = "PhD in " _ $Select(i#4=0:"Engineering", i#4=1:"Science", i#4=2:"Arts", 1:"Medicine")
                Set dean.Bio = "Expert in " _ $Select(i#3=0:"Electrical Engineering", i#3=1:"Chemistry", 1:"Physics")
                
                // Create and assign phone (SerialObject, embedded in Person)
                Set phone = ##class(University.Phone).%New()
                Set phone.Operator = $Select(i#3=0:"Verizon", i#3=1:"AT&T", 1:"T-Mobile")
                Set phone.Number = "555-DEAN-" _ $Extract("0000", 1, 4-$Length(i)) _ i
                Set dean.Phone = phone
                
                Set sc = dean.%Save()
                If $$$ISERR(sc) {
                        Write !, "Error saving dean: ", $System.Status.GetErrorText(sc)
                        Continue
                }
                
                Set faculty.Dean = dean
                Set sc = faculty.%Save()
                If $$$ISERR(sc) {
                        Write !, "Error saving faculty: ", $System.Status.GetErrorText(sc)
                        Continue
                }
        }
        
        // Generate Departments
        Write !, "Generating Departments..."
        Set facultyId = ""
        Set deptCount = 0
        For {
                Set facultyId = $Order(^University.FacultyD(facultyId))
                Quit:facultyId=""
                
                Set faculty = ##class(University.Faculty).%OpenId(facultyId)
                If '$IsObject(faculty) Continue
                
                // Create 2-3 departments per faculty
                For j = 1:1:($Random(2) + 2) {
                        Set dept = ##class(University.Department).%New()
                        Set dept.Name = $Select(j#4=0:"Electrical Engineering", j#4=1:"Computer Science", j#4=2:"Mechanical Engineering", 1:"Chemistry") _ " " _ deptCount
                        Set dept.Head = faculty.Dean
                        Set dept.Faculty = faculty
                        Set sc = dept.%Save()
                        If $$$ISERR(sc) {
                                Write !, "Error saving department: ", $System.Status.GetErrorText(sc)
                                Continue
                        }
                        Set deptCount = deptCount + 1
                }
        }
        
        // Generate Professors
        Write !, "Generating Professors..."
        Set deptId = ""
        Set profCount = 0
        For {
                Set deptId = $Order(^University.DepartmentD(deptId))
                Quit:deptId=""
                
                Set dept = ##class(University.Department).%OpenId(deptId)
                If '$IsObject(dept) Continue
                
                // Create 2-4 professors per department
                For j = 1:1:($Random(3) + 2) {
                        Set professor = ##class(University.Professor).%New()
                        Set professor.Name = "Prof. " _ $Select(profCount#5=0:"David", profCount#5=1:"Sarah", profCount#5=2:"Robert", profCount#5=3:"Emily", 1:"James") _ " " _ $Select(profCount#3=0:"Brown", profCount#3=1:"Wilson", 1:"Davis")
                        Set professor.AcademicTitle = "PhD in " _ $Select(profCount#4=0:"Physics", profCount#4=1:"Mathematics", profCount#4=2:"Biology", 1:"Computer Science")
                        Set professor.Bio = "Specializes in " _ $Select(profCount#3=0:"Theoretical Physics", profCount#3=1:"Applied Mathematics", 1:"Computational Biology")
                        Set professor.Department = dept
                        Set professor.EmailAddress = $ZConvert(professor.Name, "L") _ "@university.edu"
                        
                        // Create and assign phone (SerialObject, embedded in Person)
                        Set phone = ##class(University.Phone).%New()
                        Set phone.Operator = $Select(profCount#3=0:"Verizon", profCount#3=1:"AT&T", 1:"T-Mobile")
                        Set phone.Number = "555-PROF-" _ $Extract("0000", 1, 4-$Length(profCount)) _ profCount
                        Set professor.Phone = phone
                        
                        Set sc = professor.%Save()
                        If $$$ISERR(sc) {
                                Write !, "Error saving professor: ", $System.Status.GetErrorText(sc)
                                Continue
                        }
                        Set profCount = profCount + 1
                }
        }
        
        // Generate Groups
        Write !, "Generating Groups..."
        Set facultyId = ""
        Set groupCount = 0
        For {
                Set facultyId = $Order(^University.FacultyD(facultyId))
                Quit:facultyId=""
                
                Set faculty = ##class(University.Faculty).%OpenId(facultyId)
                If '$IsObject(faculty) Continue
                
                // Create 2-3 groups per faculty
                For j = 1:1:($Random(2) + 2) {
                        Set group = ##class(University.Group).%New()
                        Set group.Code = $Select(faculty.Name["Engineering":"ENG", faculty.Name["Science":"SCI", faculty.Name["Arts":"ART", faculty.Name["Medicine":"MED", 1:"BUS") _ $Extract("000", 1, 3-$Length(groupCount)) _ groupCount
                        Set group.Curator = faculty.Dean
                        Set group.Faculty = faculty
                        Set sc = group.%Save()
                        If $$$ISERR(sc) {
                                Write !, "Error saving group: ", $System.Status.GetErrorText(sc)
                                Continue
                        }
                        Set groupCount = groupCount + 1
                }
        }
        
        // Generate Courses
        Write !, "Generating Courses..."
        Set profId = ""
        Set courseCount = 0
        For {
                Set profId = $Order(^University.ProfessorD(profId))
                Quit:profId=""
                
                Set professor = ##class(University.Professor).%OpenId(profId)
                If '$IsObject(professor) Continue
                
                // Create 1-3 courses per professor
                For j = 1:1:($Random(3) + 1) {
                        Set course = ##class(University.Course).%New()
                        Set course.Title = $Select(courseCount#6=0:"Introduction to Physics", courseCount#6=1:"Advanced Mathematics", courseCount#6=2:"Organic Chemistry", courseCount#6=3:"Data Structures", courseCount#6=4:"Linear Algebra", 1:"Calculus") _ " " _ courseCount
                        Set course.Credits = $Select(courseCount#3=0:3, courseCount#3=1:4, 1:5)
                        Set course.Professor = professor
                        Set course.Participants = ##class(%ListOfObjects).%New()
                        Set sc = course.%Save()
                        If $$$ISERR(sc) {
                                Write !, "Error saving course: ", $System.Status.GetErrorText(sc)
                                Continue
                        }
                        Set courseCount = courseCount + 1
                }
        }
        
        // Generate Students
        Write !, "Generating Students..."
        Set groupId = ""
        Set studentCount = 0
        For {
                Set groupId = $Order(^University.GroupD(groupId))
                Quit:groupId=""
                
                Set group = ##class(University.Group).%OpenId(groupId)
                If '$IsObject(group) Continue
                
                // Create 5-10 students per group
                For j = 1:1:($Random(6) + 5) {
                        Set student = ##class(University.Student).%New()
                        Set student.Name = $Select(studentCount#6=0:"Alex", studentCount#6=1:"Maria", studentCount#6=2:"John", studentCount#6=3:"Emma", studentCount#6=4:"Chris", 1:"Lisa") _ " " _ $Select(studentCount#4=0:"Martinez", studentCount#4=1:"Garcia", studentCount#4=2:"Lee", 1:"Anderson")
                        Set student.Group = group
                        Set student.EmailAddress = $ZConvert(student.Name, "L") _ "@student.university.edu"
                        
                        // Create and assign phone (SerialObject, embedded in Person)
                        Set phone = ##class(University.Phone).%New()
                        Set phone.Operator = $Select(studentCount#3=0:"Verizon", studentCount#3=1:"AT&T", 1:"T-Mobile")
                        Set phone.Number = "555-STUD-" _ $Extract("0000", 1, 4-$Length(studentCount)) _ studentCount
                        Set student.Phone = phone
                        
                        // Assign courses with grades
                        Set student.Courses = ##class(%ArrayOfObjects).%New()
                        Set courseId = ""
                        Set courseIndex = 0
                        Set maxCourses = 3
                        For {
                                Set courseId = $Order(^University.CourseD(courseId))
                                Quit:courseId=""
                                Quit:courseIndex>=maxCourses  // Limit to 3 courses per student
                                
                                Set course = ##class(University.Course).%OpenId(courseId)
                                If '$IsObject(course) Continue
                                
                                // Random grade between 60-100
                                Set grade = $Random(41) + 60
                                Do student.Courses.SetAt(course, grade)
                                Set courseIndex = courseIndex + 1
                        }
                        
                        Set sc = student.%Save()
                        If $$$ISERR(sc) {
                                Write !, "Error saving student: ", $System.Status.GetErrorText(sc)
                                Continue
                        }
                        Set studentCount = studentCount + 1
                }
        }
        
        Write !, "Data generation completed successfully!", !
        Write "Generated: ", count, " phones, faculties, and related entities", !
        
        Quit sc
}

/// Clear all data from all tables
ClassMethod ClearAllTables() As %Status
{
        Set sc = $$$OK
        
        // Delete in reverse order of dependencies
        // Note: Phone is a %SerialObject (embedded), so it's deleted with Person objects
        Do ##class(University.Student).%DeleteExtent()
        Do ##class(University.Course).%DeleteExtent()
        Do ##class(University.Group).%DeleteExtent()
        Do ##class(University.Professor).%DeleteExtent()
        Do ##class(University.Department).%DeleteExtent()
        Do ##class(University.Faculty).%DeleteExtent()
        
        Quit sc
}

}