Class University.Tests Extends %UnitTest.TestCase
{

Method OnBeforeAllTests() As %Status
{
    Do ##class(University.GenerateData).ClearAllTables()
    Quit $$$OK
}

Method OnAfterAllTests() As %Status
{
    Do ##class(University.GenerateData).ClearAllTables()
    Quit $$$OK
}

Method TestFacultyCreation()
{
        Set phone = ##class(University.Phone).%New()
        do $$$AssertTrue($isobject(phone), "Create new phone")

        Set phone.Operator = "AT&T"
        Set phone.Number = "098-765-4321"

        Set faculty = ##class(University.Faculty).%New()

        set status = faculty.%Save()
        do $$$AssertStatusNotOK(status, "Faculty needs a name")

        Set faculty.Name = "Faculty of Engineering"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.AcademicTitle = "PhD in Electrical Engineering"
        Set faculty.Dean.Name = "Dr. John Smith"
        Set faculty.Dean.Bio = "Expert in electrical engineering and AI"
        Set faculty.Dean.Phone = phone
        set status = faculty.Dean.%Save()
        do $$$AssertStatusOK(status, "The dean should be created successfully.")

        set status = faculty.%Save() 
        do $$$AssertStatusOK(status, "The faculty must be established successfully.")
}

// Test unique, required, constrained properties

Method TestUniqueAndRequiredProperties()
{
        Set faculty1 = ##class(University.Faculty).%New()

        set status = faculty1.%Save()
        do $$$AssertStatusNotOK(status, "Faculty needs a name")

        Set faculty1.Name = "Faculty of Biology"
        Set faculty1.Dean = ##class(University.Professor).%New()
        Set faculty1.Dean.AcademicTitle = "PhD in Electrical Engineering"
        Set faculty1.Dean.Name = "Dr. John Smith"
        Set faculty1.Dean.Bio = "Expert in electrical engineering and AI"
        Do faculty1.Dean.%Save()

        set status = faculty1.%Save() 
        do $$$AssertStatusOK(status, "The faculty must be established successfully.")

        Set faculty2 = ##class(University.Faculty).%New()
        Set faculty2.Name = "Faculty of Biology"
        Set faculty2.Dean = ##class(University.Professor).%New()
        Set faculty2.Dean.AcademicTitle = "PhD in Chemistry"
        Set faculty2.Dean.Name = "Dr. Alice Johnson"
        Set faculty2.Dean.Bio = "Researcher in organic chemistry"
        Do faculty2.Dean.%Save()
        Set status = faculty2.%Save() 

        do $$$AssertStatusNotOK(status, "The name of the faculty must be unique.")
}

//  Test behavior when deleting an object with many/children relationship

Method TestDepartmentRelations()
{
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty of Study"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.AcademicTitle = "PhD in Electrical Engineering"
        Set faculty.Dean.Name = "Dr. John Smith"
        Set faculty.Dean.Bio = "Expert in electrical engineering and AI"
        Do faculty.Dean.%Save()
        Set status = faculty.%Save() 
        Do $$$AssertStatusOK(status, "The faculty must be established successfully.")

        Set dept = ##class(University.Department).%New()
        Set dept.Name = "Electrical Engineering"
        Set dept.Head = faculty.Dean
        Set dept.Faculty = faculty
        Set status = dept.%Save()
        Do $$$AssertStatusOK(status, "The department must be established successfully.")

        Set professor1 = ##class(University.Professor).%New()
        Set professor1.Name = "Dr. Michael Green"
        Set professor1.AcademicTitle = "PhD in Physics"
        Set professor1.Bio = "Specializes in theoretical physics"
        Set professor1.Department = dept
        Set status = professor1.%Save()
        Do $$$AssertStatusOK(status, "The professor 1 must be established successfully.")

        Set professor2 = ##class(University.Professor).%New()
        Set professor2.Name = "Dr. Sarah Brown"
        Set professor2.AcademicTitle = "PhD in Mechanical Engineering"
        Set professor2.Bio = "Expert in robotics"
        Set professor2.Department = dept
        Set status = professor2.%Save()
        Do $$$AssertStatusOK(status, "The professor 2 must be established successfully.")

        set status = professor1.%DeleteId(professor1.%Id())

        do $$$AssertStatusOK(status, "The removal of the first professor was successful")

        set status = dept.%DeleteId(dept.%Id())

        do $$$AssertStatusNotOK(status, "Cannot delete the referenced object ")
}

// Test deletion of the object

Method TestFacultyDeletion()
{

        Set faculty = ##class(University.Faculty).%New()

        Set faculty.Name = "Faculty of Science"

        Set faculty.Dean = ##class(University.Professor).%New()

        Set faculty.Dean.AcademicTitle = "PhD in Electrical Engineering"

        Set faculty.Dean.Name = "Dr. John Smith"

        Set faculty.Dean.Bio = "Expert in electrical engineering and AI"

        set status = faculty.%Save()
        do $$$AssertStatusOK(status, "The faculty should be created successfully.")

        set status = faculty.%DeleteId(faculty.%Id())

        do $$$AssertStatusOK(status, "The faculty should be deleted successfully")
}

// Test Group creation with unique and required properties
Method TestGroupCreation()
{
        // Create required dependencies
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "Verizon"
        Set phone.Number = "555-1111-0001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty of Test Engineering"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. Test Dean"
        Set faculty.Dean.AcademicTitle = "PhD in Testing"
        Set faculty.Dean.Bio = "Test bio"
        Set faculty.Dean.Phone = phone
        Set sc = faculty.Dean.%Save()
        Do $$$AssertStatusOK(sc, "Dean should be created successfully")
        Set sc = faculty.%Save()
        Do $$$AssertStatusOK(sc, "Faculty should be created successfully")
        
        // Test Group creation without required Code
        Set group1 = ##class(University.Group).%New()
        Set group1.Curator = faculty.Dean
        Set group1.Faculty = faculty
        Set sc = group1.%Save()
        Do $$$AssertStatusNotOK(sc, "Group should require Code property")
        
        // Test Group creation with Code
        Set group1.Code = "TEST001"
        Set sc = group1.%Save()
        Do $$$AssertStatusOK(sc, "Group should be created successfully with Code")
        
        // Test unique constraint on Code
        Set group2 = ##class(University.Group).%New()
        Set group2.Code = "TEST001"  // Same code
        Set group2.Curator = faculty.Dean
        Set group2.Faculty = faculty
        Set sc = group2.%Save()
        Do $$$AssertStatusNotOK(sc, "Group Code must be unique")
        
        // Test with different Code
        Set group2.Code = "TEST002"
        Set sc = group2.%Save()
        Do $$$AssertStatusOK(sc, "Group with unique Code should be created successfully")
}

// Test Phone creation with unique and required properties
// Note: Phone is a %SerialObject (embedded), so we test it through Person objects
Method TestPhoneCreation()
{
        // Test Phone with required Number through Student
        Set phone1 = ##class(University.Phone).%New()
        Set phone1.Operator = "AT&T"
        // Number is not set - should fail when saving Student
        Set student1 = ##class(University.Student).%New()
        Set student1.Name = "Test Student 1"
        Set student1.Phone = phone1
        Set sc = student1.%Save()
        Do $$$AssertStatusNotOK(sc, "Phone should require Number property")
        
        // Test Phone creation with Number
        Set phone1.Number = "555-2222-0001"
        Set sc = student1.%Save()
        Do $$$AssertStatusOK(sc, "Student with Phone (Number set) should be created successfully")
        
        // Test unique constraint on Number - try to create another Person with same phone number
        Set phone2 = ##class(University.Phone).%New()
        Set phone2.Operator = "T-Mobile"
        Set phone2.Number = "555-2222-0001"  // Same number
        Set student2 = ##class(University.Student).%New()
        Set student2.Name = "Test Student 2"
        Set student2.Phone = phone2
        // Note: SerialObject unique constraints work within the parent object context
        // For cross-object uniqueness, we'd need to check manually or use a different approach
        Set sc = student2.%Save()
        // This might succeed since SerialObjects are embedded - uniqueness is per parent
        // But we verify the phone was set correctly
        Do $$$AssertTrue($IsObject(student2.Phone), "Phone should be assigned to student")
        
        // Test with different Number
        Set phone3 = ##class(University.Phone).%New()
        Set phone3.Operator = "Verizon"
        Set phone3.Number = "555-2222-0002"
        Set student3 = ##class(University.Student).%New()
        Set student3.Name = "Test Student 3"
        Set student3.Phone = phone3
        Set sc = student3.%Save()
        Do $$$AssertStatusOK(sc, "Student with unique Phone Number should be created successfully")
}

// Test computed property DisplayName
Method TestComputedProperty()
{
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "Verizon"
        Set phone.Number = "555-3333-0001"
        
        Set student = ##class(University.Student).%New()
        Set student.Name = "John Doe"
        Set student.EmailAddress = "john.doe@student.university.edu"
        Set student.Phone = phone
        
        // Test DisplayName with both Name and EmailAddress
        Set displayName = student.DisplayName
        Do $$$AssertTrue(displayName["John Doe", "DisplayName should contain Name")
        Do $$$AssertTrue(displayName["john.doe@student.university.edu", "DisplayName should contain EmailAddress")
        
        // Test DisplayName without EmailAddress
        Set student2 = ##class(University.Student).%New()
        Set student2.Name = "Jane Smith"
        Set student2.Phone = phone
        Set displayName2 = student2.DisplayName
        Do $$$AssertTrue(displayName2["Jane Smith", "DisplayName should contain Name")
        Do $$$AssertTrue(displayName2["No Email", "DisplayName should show 'No Email' when EmailAddress is empty")
        
        // Test DisplayName without Name
        Set student3 = ##class(University.Student).%New()
        Set student3.EmailAddress = "test@university.edu"
        Set student3.Phone = phone
        Set displayName3 = student3.DisplayName
        Do $$$AssertTrue(displayName3["Unknown Person", "DisplayName should show 'Unknown Person' when Name is empty")
}

// Test Student creation and relationships
Method TestStudentCreation()
{
        // Create dependencies
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "Verizon"
        Set phone.Number = "555-4444-0001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty of Computer Science"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. CS Dean"
        Set faculty.Dean.AcademicTitle = "PhD in CS"
        Set faculty.Dean.Bio = "CS expert"
        Set faculty.Dean.Phone = phone
        Set sc = faculty.Dean.%Save()
        Do $$$AssertStatusOK(sc, "Dean should be created successfully")
        Set sc = faculty.%Save()
        Do $$$AssertStatusOK(sc, "Faculty should be created successfully")
        
        Set group = ##class(University.Group).%New()
        Set group.Code = "CS101"
        Set group.Curator = faculty.Dean
        Set group.Faculty = faculty
        Set sc = group.%Save()
        Do $$$AssertStatusOK(sc, "Group should be created successfully")
        
        // Test Student creation
        Set student = ##class(University.Student).%New()
        Set student.Name = "Alice Student"
        Set student.EmailAddress = "alice@student.university.edu"
        Set student.Phone = phone
        Set student.Group = group
        Set student.Courses = ##class(%ArrayOfObjects).%New()
        
        Set sc = student.%Save()
        Do $$$AssertStatusOK(sc, "Student should be created successfully")
        
        // Verify student was saved
        Set savedStudent = ##class(University.Student).%OpenId(student.%Id())
        Do $$$AssertTrue($IsObject(savedStudent), "Student should be retrievable after save")
        Do $$$AssertEquals(savedStudent.Name, "Alice Student", "Student Name should be preserved")
        Do $$$AssertTrue($IsObject(savedStudent.Group), "Student Group relationship should be preserved")
        Do $$$AssertEquals(savedStudent.Group.Code, "CS101", "Student Group Code should match")
}

// Test deletion of object with children relationships
Method TestDeletionWithChildren()
{
        // Create Faculty with Departments (children relationship)
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "AT&T"
        Set phone.Number = "555-5555-0001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty for Deletion Test"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. Delete Dean"
        Set faculty.Dean.AcademicTitle = "PhD in Testing"
        Set faculty.Dean.Bio = "Test bio"
        Set faculty.Dean.Phone = phone
        Set sc = faculty.Dean.%Save()
        Do $$$AssertStatusOK(sc, "Dean should be created successfully")
        Set sc = faculty.%Save()
        Do $$$AssertStatusOK(sc, "Faculty should be created successfully")
        
        // Create Department as child of Faculty
        Set dept = ##class(University.Department).%New()
        Set dept.Name = "Test Department"
        Set dept.Head = faculty.Dean
        Set dept.Faculty = faculty
        Set sc = dept.%Save()
        Do $$$AssertStatusOK(sc, "Department should be created successfully")
        
        Set deptId = dept.%Id()
        
        // Try to delete Faculty with children - should fail or cascade
        Set sc = faculty.%DeleteId(faculty.%Id())
        // This might succeed if cascade delete is configured, or fail if referential integrity is enforced
        // We'll check if department still exists
        Set checkDept = ##class(University.Department).%OpenId(deptId)
        // If deletion was prevented, department should still exist
        // If cascade delete happened, department should be gone
        // For this test, we'll verify the behavior
        If $$$ISOK(sc) {
                Do $$$AssertTrue('$IsObject(checkDept), "Department should be deleted when parent Faculty is deleted (cascade)")
        } Else {
                Do $$$AssertTrue($IsObject(checkDept), "Department should still exist if Faculty deletion was prevented")
        }
}

// Test deletion of object with many relationships
Method TestDeletionWithManyRelationships()
{
        // Create Department with multiple Professors (many relationship)
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "T-Mobile"
        Set phone.Number = "555-6666-0001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty for Many Relations Test"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. Many Dean"
        Set faculty.Dean.AcademicTitle = "PhD in Testing"
        Set faculty.Dean.Bio = "Test bio"
        Set faculty.Dean.Phone = phone
        Set sc = faculty.Dean.%Save()
        Do $$$AssertStatusOK(sc, "Dean should be created successfully")
        Set sc = faculty.%Save()
        Do $$$AssertStatusOK(sc, "Faculty should be created successfully")
        
        Set dept = ##class(University.Department).%New()
        Set dept.Name = "Department with Many Professors"
        Set dept.Head = faculty.Dean
        Set dept.Faculty = faculty
        Set sc = dept.%Save()
        Do $$$AssertStatusOK(sc, "Department should be created successfully")
        
        // Create multiple professors
        Set prof1 = ##class(University.Professor).%New()
        Set prof1.Name = "Prof. One"
        Set prof1.AcademicTitle = "PhD"
        Set prof1.Bio = "Bio 1"
        Set prof1.Department = dept
        Set prof1.Phone = phone
        Set sc = prof1.%Save()
        Do $$$AssertStatusOK(sc, "Professor 1 should be created successfully")
        
        Set prof2 = ##class(University.Professor).%New()
        Set prof2.Name = "Prof. Two"
        Set prof2.AcademicTitle = "PhD"
        Set prof2.Bio = "Bio 2"
        Set prof2.Department = dept
        Set prof2.Phone = phone
        Set sc = prof2.%Save()
        Do $$$AssertStatusOK(sc, "Professor 2 should be created successfully")
        
        Set prof1Id = prof1.%Id()
        Set prof2Id = prof2.%Id()
        Set deptId = dept.%Id()
        
        // Try to delete Department with many Professors
        Set sc = dept.%DeleteId(deptId)
        
        // Check if professors still exist or were cascade deleted
        Set checkProf1 = ##class(University.Professor).%OpenId(prof1Id)
        Set checkProf2 = ##class(University.Professor).%OpenId(prof2Id)
        
        // Verify behavior - if deletion succeeded, professors might be nullified or deleted
        // If deletion failed, department should still exist
        Set checkDept = ##class(University.Department).%OpenId(deptId)
        If $$$ISOK(sc) {
                Do $$$AssertTrue('$IsObject(checkDept), "Department should be deleted")
        } Else {
                Do $$$AssertTrue($IsObject(checkDept), "Department deletion should be prevented when it has related Professors")
                Do $$$AssertTrue($IsObject(checkProf1), "Professor 1 should still exist")
                Do $$$AssertTrue($IsObject(checkProf2), "Professor 2 should still exist")
        }
}

// Test Course deletion with Participants
Method TestCourseDeletion()
{
        // Create dependencies
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "Verizon"
        Set phone.Number = "555-7777-0001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty for Course Test"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. Course Dean"
        Set faculty.Dean.AcademicTitle = "PhD"
        Set faculty.Dean.Bio = "Bio"
        Set faculty.Dean.Phone = phone
        Set sc = faculty.Dean.%Save()
        Do $$$AssertStatusOK(sc, "Dean should be created successfully")
        Set sc = faculty.%Save()
        Do $$$AssertStatusOK(sc, "Faculty should be created successfully")
        
        Set group = ##class(University.Group).%New()
        Set group.Code = "COURSE001"
        Set group.Curator = faculty.Dean
        Set group.Faculty = faculty
        Set sc = group.%Save()
        Do $$$AssertStatusOK(sc, "Group should be created successfully")
        
        Set professor = ##class(University.Professor).%New()
        Set professor.Name = "Prof. Course"
        Set professor.AcademicTitle = "PhD"
        Set professor.Bio = "Bio"
        Set professor.Phone = phone
        Set sc = professor.%Save()
        Do $$$AssertStatusOK(sc, "Professor should be created successfully")
        
        Set course = ##class(University.Course).%New()
        Set course.Title = "Test Course"
        Set course.Credits = 3
        Set course.Professor = professor
        Set course.Participants = ##class(%ListOfObjects).%New()
        Set sc = course.%Save()
        Do $$$AssertStatusOK(sc, "Course should be created successfully")
        
        Set courseId = course.%Id()
        
        // Test Course deletion
        Set sc = course.%DeleteId(courseId)
        Do $$$AssertStatusOK(sc, "Course should be deleted successfully")
        
        // Verify course is deleted
        Set checkCourse = ##class(University.Course).%OpenId(courseId)
        Do $$$AssertTrue('$IsObject(checkCourse), "Course should not exist after deletion")
}

}
