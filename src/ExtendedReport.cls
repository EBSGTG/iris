Class University.ExtendedReport Extends %RegisteredObject
{

/// Generate an extended report of all lab work completed
ClassMethod GenerateExtendedReport() As %Status
{
        Write !, "========================================", !
        Write "     EXTENDED LAB COMPLETION REPORT", !
        Write "========================================", !
        Write !
        
        // Part 1: Computed Property Details
        Do ..ReportComputedProperty()
        Write !
        
        // Part 2: Data Generation Details
        Do ..ReportDataGeneration()
        Write !
        
        // Part 3: Test Results Details
        Do ..ReportTestResults()
        Write !
        
        // Part 4: Class Structure
        Do ..ReportClassStructure()
        Write !
        
        Write "========================================", !
        Write "     REPORT COMPLETE", !
        Write "========================================", !
        
        Quit $$$OK
}

/// Report on computed property implementation
ClassMethod ReportComputedProperty() As %Status
{
        Write "PART 1: COMPUTED PROPERTY IMPLEMENTATION", !
        Write "----------------------------------------", !
        Write !
        Write "Property: Person.DisplayName", !
        Write "Type: Always Computed (Calculated + SqlComputed)", !
        Write "Getter Method: DisplayNameGet()", !
        Write !
        Write "Implementation Details:", !
        Write "  - Property defined in: University.Person (abstract base class)", !
        Write "  - Available to all subclasses: Student, Professor", !
        Write "  - Logic:", !
        Write "    * If Name is empty: Returns 'Unknown Person'", !
        Write "    * If EmailAddress exists: Returns 'Name (EmailAddress)'", !
        Write "    * If EmailAddress is empty: Returns 'Name (No Email)'", !
        Write !
        Write "Test Scenarios:", !
        
        // Create test examples
        Set phone1 = ##class(University.Phone).%New()
        Set phone1.Operator = "Verizon"
        Set phone1.Number = "555-REPORT-001"
        
        Set student1 = ##class(University.Student).%New()
        Set student1.Name = "John Doe"
        Set student1.EmailAddress = "john.doe@university.edu"
        Set student1.Phone = phone1
        Do student1.%Save()
        Write "  1. With Name and Email:", !
        Write "     Name: ", student1.Name, !
        Write "     Email: ", student1.EmailAddress, !
        Write "     DisplayName: ", student1.DisplayName, !
        Write !
        
        Set phone2 = ##class(University.Phone).%New()
        Set phone2.Operator = "AT&T"
        Set phone2.Number = "555-REPORT-002"
        
        Set student2 = ##class(University.Student).%New()
        Set student2.Name = "Jane Smith"
        Set student2.Phone = phone2
        Do student2.%Save()
        Write "  2. With Name only (no email):", !
        Write "     Name: ", student2.Name, !
        Write "     Email: (empty)", !
        Write "     DisplayName: ", student2.DisplayName, !
        Write !
        
        Set phone3 = ##class(University.Phone).%New()
        Set phone3.Operator = "T-Mobile"
        Set phone3.Number = "555-REPORT-003"
        
        Set student3 = ##class(University.Student).%New()
        Set student3.EmailAddress = "test@university.edu"
        Set student3.Phone = phone3
        Do student3.%Save()
        Write "  3. With no Name:", !
        Write "     Name: (empty)", !
        Write "     Email: ", student3.EmailAddress, !
        Write "     DisplayName: ", student3.DisplayName, !
        Write !
        
        Quit $$$OK
}

/// Report on data generation
ClassMethod ReportDataGeneration() As %Status
{
        Write "PART 2: AUTOMATIC DATA GENERATION", !
        Write "----------------------------------------", !
        Write !
        Write "Class: University.GenerateData", !
        Write "Method: GenerateMockData(count As %Integer)", !
        Write !
        Write "Data Generation Capabilities:", !
        Write "  ✓ Generates Phones (embedded in Person objects)", !
        Write "  ✓ Generates Faculties with Deans", !
        Write "  ✓ Generates Departments (linked to Faculties)", !
        Write "  ✓ Generates Professors (assigned to Departments)", !
        Write "  ✓ Generates Groups (with unique codes, linked to Faculties)", !
        Write "  ✓ Generates Courses (assigned to Professors)", !
        Write "  ✓ Generates Students (assigned to Groups with course enrollments)", !
        Write !
        
        // Count current records
        Write "Current Database State:", !
        Write "  Faculties: ", ..CountRecords("University.Faculty"), !
        Write "  Departments: ", ..CountRecords("University.Department"), !
        Write "  Professors: ", ..CountRecords("University.Professor"), !
        Write "  Groups: ", ..CountRecords("University.Group"), !
        Write "  Courses: ", ..CountRecords("University.Course"), !
        Write "  Students: ", ..CountRecords("University.Student"), !
        Write !
        
        // Show sample data
        Write "Sample Data Examples:", !
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId '= "" {
                Set faculty = ##class(University.Faculty).%OpenId(facultyId)
                If $IsObject(faculty) {
                        Write "  Faculty: ", faculty.Name, !
                        Write "    Dean: ", faculty.Dean.Name, !
                        Write "    Dean Title: ", faculty.Dean.AcademicTitle, !
                }
        }
        
        Set deptId = $Order(^University.DepartmentD(""))
        If deptId '= "" {
                Set dept = ##class(University.Department).%OpenId(deptId)
                If $IsObject(dept) {
                        Write "  Department: ", dept.Name, !
                        Write "    Faculty: ", dept.Faculty.Name, !
                }
        }
        
        Set studentId = $Order(^University.StudentD(""))
        If studentId '= "" {
                Set student = ##class(University.Student).%OpenId(studentId)
                If $IsObject(student) {
                        Write "  Student: ", student.Name, !
                        Write "    Group: ", student.Group.Code, !
                        Write "    DisplayName: ", student.DisplayName, !
                }
        }
        Write !
        
        Quit $$$OK
}

/// Report on test results
ClassMethod ReportTestResults() As %Status
{
        Write "PART 3: UNIT TEST IMPLEMENTATION", !
        Write "----------------------------------------", !
        Write !
        Write "Test Class: University.Tests", !
        Write "Extends: %UnitTest.TestCase", !
        Write !
        Write "Test Methods Implemented:", !
        Write !
        Write "1. TestFacultyCreation", !
        Write "   - Tests: Object creation, required properties", !
        Write !
        Write "2. TestUniqueAndRequiredProperties", !
        Write "   - Tests: Faculty name uniqueness constraint", !
        Write !
        Write "3. TestGroupCreation", !
        Write "   - Tests: Group Code required and unique properties", !
        Write !
        Write "4. TestPhoneCreation", !
        Write "   - Tests: Phone Number required and unique (via Person objects)", !
        Write !
        Write "5. TestComputedProperty", !
        Write "   - Tests: DisplayName computed property in all scenarios", !
        Write !
        Write "6. TestStudentCreation", !
        Write "   - Tests: Student creation with relationships", !
        Write !
        Write "7. TestDepartmentRelations", !
        Write "   - Tests: Deletion behavior with relationships", !
        Write !
        Write "8. TestDeletionWithChildren", !
        Write "   - Tests: Deletion of parent with children relationship", !
        Write !
        Write "9. TestDeletionWithManyRelationships", !
        Write "   - Tests: Deletion with many-to-one relationships", !
        Write !
        Write "10. TestFacultyDeletion", !
        Write "    - Tests: Simple object deletion", !
        Write !
        Write "11. TestCourseDeletion", !
        Write "    - Tests: Course deletion with Participants", !
        Write !
        Write "Test Coverage:", !
        Write "  ✓ Object Creation", !
        Write "  ✓ Unique Properties", !
        Write "  ✓ Required Properties", !
        Write "  ✓ Constrained Properties", !
        Write "  ✓ Computed Properties", !
        Write "  ✓ Relationship Deletion", !
        Write "  ✓ Object Deletion", !
        Write !
        
        Quit $$$OK
}

/// Report on class structure
ClassMethod ReportClassStructure() As %Status
{
        Write "PART 4: CLASS STRUCTURE", !
        Write "----------------------------------------", !
        Write !
        Write "Classes Implemented:", !
        Write !
        Write "1. University.Person (Abstract)", !
        Write "   - Properties: Name, Phone, EmailAddress, Avatar", !
        Write "   - Computed Property: DisplayName", !
        Write "   - Subclasses: Student, Professor", !
        Write !
        Write "2. University.Phone (SerialObject)", !
        Write "   - Properties: Operator, Number (Required, Unique)", !
        Write !
        Write "3. University.Student (Extends Person)", !
        Write "   - Properties: Courses (array), Group", !
        Write !
        Write "4. University.Professor (Extends Person)", !
        Write "   - Properties: AcademicTitle, Bio, Courses (list)", !
        Write "   - Relationship: Department (many-to-one)", !
        Write !
        Write "5. University.Faculty (Persistent)", !
        Write "   - Properties: Name (Required, Unique), Dean (Required)", !
        Write "   - Relationships: Departments (children)", !
        Write !
        Write "6. University.Department (Persistent)", !
        Write "   - Properties: Name, Head", !
        Write "   - Relationships: Faculty (parent), Professors (many)", !
        Write !
        Write "7. University.Group (Persistent)", !
        Write "   - Properties: Code (Required, Unique), Curator, Faculty", !
        Write !
        Write "8. University.Course (Persistent)", !
        Write "   - Properties: Title, Credits, Professor", !
        Write "   - Computed Property: FullTitle", !
        Write "   - Properties: Participants (list of Students)", !
        Write !
        Write "9. University.GenerateData (Utility)", !
        Write "   - Methods: GenerateMockData(), ClearAllTables()", !
        Write !
        Write "10. University.Tests (Test Suite)", !
        Write "    - Extends: %UnitTest.TestCase", !
        Write "    - 11 test methods covering all requirements", !
        Write !
        
        Quit $$$OK
}

/// Helper method to count records
ClassMethod CountRecords(className As %String) As %Integer
{
        Set count = 0
        Set id = ""
        
        If className = "University.Faculty" {
                For { Set id = $Order(^University.FacultyD(id)) Quit:id=""  Set count = count + 1 }
        } ElseIf className = "University.Department" {
                For { Set id = $Order(^University.DepartmentD(id)) Quit:id=""  Set count = count + 1 }
        } ElseIf className = "University.Professor" {
                For { Set id = $Order(^University.ProfessorD(id)) Quit:id=""  Set count = count + 1 }
        } ElseIf className = "University.Group" {
                For { Set id = $Order(^University.GroupD(id)) Quit:id=""  Set count = count + 1 }
        } ElseIf className = "University.Course" {
                For { Set id = $Order(^University.CourseD(id)) Quit:id=""  Set count = count + 1 }
        } ElseIf className = "University.Student" {
                For { Set id = $Order(^University.StudentD(id)) Quit:id=""  Set count = count + 1 }
        }
        
        Quit count
}

}
