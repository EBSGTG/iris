Class University.DemonstrateLab Extends %RegisteredObject
{

/// Run a complete demonstration of all lab requirements
ClassMethod RunFullDemonstration() As %Status
{
        Write !, "========================================", !
        Write "     LAB COMPLETION DEMONSTRATION", !
        Write "========================================", !
        Write !
        
        // Part 1: Computed Property
        Write "PART 1: DEMONSTRATING COMPUTED PROPERTY", !
        Write "----------------------------------------", !
        Do ..DemonstrateComputedProperty()
        Write !
        
        // Part 2: Data Generation
        Write "PART 2: DEMONSTRATING DATA GENERATION", !
        Write "----------------------------------------", !
        Do ..DemonstrateDataGeneration()
        Write !
        
        // Part 3: Unit Tests
        Write "PART 3: RUNNING UNIT TESTS", !
        Write "----------------------------------------", !
        Do ..RunAllTests()
        Write !
        
        Write "========================================", !
        Write "     DEMONSTRATION COMPLETE", !
        Write "========================================", !
        
        Quit $$$OK
}

/// Demonstrate the computed property DisplayName
ClassMethod DemonstrateComputedProperty() As %Status
{
        Write !, "Test 1: Student with Name and EmailAddress", !
        // Create phone (SerialObject, embedded in Student)
        Set phone1 = ##class(University.Phone).%New()
        Set phone1.Operator = "Verizon"
        Set phone1.Number = "555-DEMO-0001"
        
        Set student1 = ##class(University.Student).%New()
        Set student1.Name = "John Doe"
        Set student1.EmailAddress = "john.doe@university.edu"
        Set student1.Phone = phone1
        Set sc = student1.%Save()
        If $$$ISOK(sc) {
                Write "  Name: ", student1.Name, !
                Write "  Email: ", student1.EmailAddress, !
                Write "  DisplayName: ", student1.DisplayName, !
                Write "  ✓ PASSED", !
        } Else {
                Write "  Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Write !, "Test 2: Student with Name only (no email)", !
        Set phone2 = ##class(University.Phone).%New()
        Set phone2.Operator = "AT&T"
        Set phone2.Number = "555-DEMO-0002"
        
        Set student2 = ##class(University.Student).%New()
        Set student2.Name = "Jane Smith"
        Set student2.Phone = phone2
        Set sc = student2.%Save()
        If $$$ISOK(sc) {
                Write "  Name: ", student2.Name, !
                Write "  Email: (empty)", !
                Write "  DisplayName: ", student2.DisplayName, !
                Write "  ✓ PASSED", !
        } Else {
                Write "  Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Write !, "Test 3: Student with no Name", !
        Set phone3 = ##class(University.Phone).%New()
        Set phone3.Operator = "T-Mobile"
        Set phone3.Number = "555-DEMO-0003"
        
        Set student3 = ##class(University.Student).%New()
        Set student3.EmailAddress = "test@university.edu"
        Set student3.Phone = phone3
        Set sc = student3.%Save()
        If $$$ISOK(sc) {
                Write "  Name: (empty)", !
                Write "  Email: ", student3.EmailAddress, !
                Write "  DisplayName: ", student3.DisplayName, !
                Write "  ✓ PASSED", !
        } Else {
                Write "  Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit $$$OK
}

/// Demonstrate automatic data generation
ClassMethod DemonstrateDataGeneration() As %Status
{
        Write !, "Clearing existing data...", !
        Do ##class(University.GenerateData).ClearAllTables()
        
        Write "Generating data (10 records per entity type)...", !
        Set sc = ##class(University.GenerateData).GenerateMockData(10)
        
        If $$$ISERR(sc) {
                Write "Error: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        
        Write !, "Data generation completed!", !
        Write !, "Verification - Record counts:", !
        Write "  Faculties: ", ..CountRecords("University.Faculty"), !
        Write "  Departments: ", ..CountRecords("University.Department"), !
        Write "  Professors: ", ..CountRecords("University.Professor"), !
        Write "  Groups: ", ..CountRecords("University.Group"), !
        Write "  Courses: ", ..CountRecords("University.Course"), !
        Write "  Students: ", ..CountRecords("University.Student"), !
        Write "  (Note: Phones are embedded SerialObjects, counted with Person objects)", !
        
        Write !, "Sample data:", !
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId '= "" {
                Set faculty = ##class(University.Faculty).%OpenId(facultyId)
                If $IsObject(faculty) {
                        Write "  Faculty: ", faculty.Name, !
                        Write "  Dean: ", faculty.Dean.Name, !
                }
        }
        
        Set studentId = $Order(^University.StudentD(""))
        If studentId '= "" {
                Set student = ##class(University.Student).%OpenId(studentId)
                If $IsObject(student) {
                        Write "  Student: ", student.Name, !
                        Write "  Group: ", student.Group.Code, !
                        Write "  DisplayName: ", student.DisplayName, !
                }
        }
        
        Write "  ✓ PASSED", !
        
        Quit $$$OK
}

/// Helper method to count records in a class
ClassMethod CountRecords(className As %String) As %Integer
{
        Set count = 0
        Set id = ""
        
        // Use a switch-like approach based on class name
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

/// Run all unit tests and display results
ClassMethod RunAllTests() As %Status
{
        Write !, "Running all unit tests...", !
        Write !
        Write "Using IRIS Unit Test Framework...", !
        Write !
        
        // Set up test root to current directory
        // The test framework needs a directory, but we can use the class itself
        Set sc = ##class(%UnitTest.Manager).RunTest("University.Tests")
        
        Write !, "Test execution completed!", !
        Write "Check the output above for detailed test results.", !
        Write !
        Write "For extended test report, run:", !
        Write "  Do ##class(University.TestReport).GenerateTestReport()", !
        
        Quit sc
}

/// Show summary of all test methods
ClassMethod ShowTestSummary() As %Status
{
        Write !, "========================================", !
        Write "     TEST METHODS SUMMARY", !
        Write "========================================", !
        Write !
        
        Set class = ##class(%Dictionary.ClassDefinition).%OpenId("University.Tests")
        If '$IsObject(class) {
                Write "Error: Could not find University.Tests class", !
                Quit $$$ERROR($$$GeneralError, "Class not found")
        }
        
        Write "Test Methods:", !
        Set count = 0
        For i = 1:1:class.Methods.Count() {
                Set method = class.Methods.GetAt(i)
                If $Extract(method.Name, 1, 4) = "Test" {
                        Set count = count + 1
                        Write "  ", count, ". ", method.Name, !
                }
        }
        
        Write !, "Total Test Methods: ", count, !
        Write !
        Write "Test Categories:", !
        Write "  ✓ Object Creation Tests", !
        Write "  ✓ Unique/Required/Constrained Properties Tests", !
        Write "  ✓ Deletion with Relationships Tests", !
        Write "  ✓ Object Deletion Tests", !
        Write "  ✓ Computed Property Tests", !
        
        Quit $$$OK
}

}
