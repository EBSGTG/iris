Class University.CreateMockData Extends %RegisteredObject
{

/// Create simple mock data for testing REST service and CSP page
ClassMethod CreateSimpleMockData() As %Status
{
        Write !, "========================================", !
        Write "     CREATING MOCK DATA", !
        Write "========================================", !, !
        
        // Clear existing data first
        Write "Clearing existing data...", !
        Do ##class(University.GenerateData).ClearAllTables()
        
        // Create Faculties with Deans
        Write !, "Creating Faculties and Deans...", !
        
        // Faculty 1: Computer Science
        Set faculty1 = ##class(University.Faculty).%New()
        Set faculty1.Name = "Faculty of Computer Science"
        
        Set dean1 = ##class(University.Professor).%New()
        Set dean1.Name = "Dr. John Smith"
        Set dean1.AcademicTitle = "PhD in Computer Science"
        Set dean1.Bio = "Expert in Artificial Intelligence"
        Set dean1.EmailAddress = "john.smith@university.edu"
        
        Set phone1 = ##class(University.Phone).%New()
        Set phone1.Operator = "Verizon"
        Set phone1.Number = "555-0100"
        Set dean1.Phone = phone1
        
        Set sc = dean1.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dean1: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        
        Set faculty1.Dean = dean1
        Set sc = faculty1.%Save()
        If $$$ISERR(sc) {
                Write "Error saving faculty1: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", faculty1.Name, " (Dean: ", dean1.Name, ")", !
        
        // Faculty 2: Engineering
        Set faculty2 = ##class(University.Faculty).%New()
        Set faculty2.Name = "Faculty of Engineering"
        
        Set dean2 = ##class(University.Professor).%New()
        Set dean2.Name = "Dr. Alice Johnson"
        Set dean2.AcademicTitle = "PhD in Electrical Engineering"
        Set dean2.Bio = "Expert in Power Systems "
        Set dean2.EmailAddress = "alice.johnson@university.edu"
        
        Set phone2 = ##class(University.Phone).%New()
        Set phone2.Operator = "AT&T"
        Set phone2.Number = "555-0200"
        Set dean2.Phone = phone2
        
        Set sc = dean2.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dean2: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        
        Set faculty2.Dean = dean2
        Set sc = faculty2.%Save()
        If $$$ISERR(sc) {
                Write "Error saving faculty2: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", faculty2.Name, " (Dean: ", dean2.Name, ")", !
        
        // Faculty 3: Business
        Set faculty3 = ##class(University.Faculty).%New()
        Set faculty3.Name = "Faculty of Business"
        
        Set dean3 = ##class(University.Professor).%New()
        Set dean3.Name = "Dr. Michael Brown"
        Set dean3.AcademicTitle = "PhD in Business Administration"
        Set dean3.Bio = "Expert in Strategic "
        Set dean3.EmailAddress = "michael.brown@university.edu"
        
        Set phone3 = ##class(University.Phone).%New()
        Set phone3.Operator = "T-Mobile"
        Set phone3.Number = "555-0300"
        Set dean3.Phone = phone3
        
        Set sc = dean3.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dean3: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        
        Set faculty3.Dean = dean3
        Set sc = faculty3.%Save()
        If $$$ISERR(sc) {
                Write "Error saving faculty3: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", faculty3.Name, " (Dean: ", dean3.Name, ")", !
        
        // Create Departments
        Write !, "Creating Departments...", !
        
        // Department 1: Computer Science
        Set dept1 = ##class(University.Department).%New()
        Set dept1.Name = "Computer Science Department"
        Set dept1.Head = dean1
        Set dept1.Faculty = faculty1
        Set sc = dept1.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept1: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept1.Name, " (Faculty: ", faculty1.Name, ")", !
        
        // Department 2: Software Engineering
        Set dept2 = ##class(University.Department).%New()
        Set dept2.Name = "Software Engineering Department"
        Set dept2.Head = dean1
        Set dept2.Faculty = faculty1
        Set sc = dept2.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept2: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept2.Name, " (Faculty: ", faculty1.Name, ")", !
        
        // Department 3: Electrical Engineering
        Set dept3 = ##class(University.Department).%New()
        Set dept3.Name = "Electrical Engineering Department"
        Set dept3.Head = dean2
        Set dept3.Faculty = faculty2
        Set sc = dept3.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept3: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept3.Name, " (Faculty: ", faculty2.Name, ")", !
        
        // Department 4: Mechanical Engineering
        Set dept4 = ##class(University.Department).%New()
        Set dept4.Name = "Mechanical Engineering Department"
        Set dept4.Head = dean2
        Set dept4.Faculty = faculty2
        Set sc = dept4.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept4: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept4.Name, " (Faculty: ", faculty2.Name, ")", !
        
        // Department 5: Business Administration
        Set dept5 = ##class(University.Department).%New()
        Set dept5.Name = "Business Administration Department"
        Set dept5.Head = dean3
        Set dept5.Faculty = faculty3
        Set sc = dept5.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept5: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept5.Name, " (Faculty: ", faculty3.Name, ")", !
        
        // Department 6: Finance
        Set dept6 = ##class(University.Department).%New()
        Set dept6.Name = "Finance Department"
        Set dept6.Head = dean3
        Set dept6.Faculty = faculty3
        Set sc = dept6.%Save()
        If $$$ISERR(sc) {
                Write "Error saving dept6: ", $System.Status.GetErrorText(sc), !
                Quit sc
        }
        Write "  ✓ Created: ", dept6.Name, " (Faculty: ", faculty3.Name, ")", !
        
        // Summary
        Write !, "========================================", !
        Write "     MOCK DATA CREATED SUCCESSFULLY", !
        Write "========================================", !
        Write !, "Summary:", !
        Write "  - Faculties: 3", !
        Write "  - Departments: 6", !
        Write "  - Professors (Deans): 3", !
        Write !, "You can now:", !
        Write "  1. View data in CSP page: http://localhost:52773/csp/user/DepartmentList.csp", !
        Write "  2. Test REST service: Do ##class(University.RESTClient).TestGetAll()", !
        Write "  3. Test REST in browser: http://localhost:52773/csp/rest/department", !
        
        Quit $$$OK
}

/// Quick method to create just a few departments for quick testing
ClassMethod CreateQuickTestData() As %Status
{
        Write !, "Creating quick test data...", !
        
        // Get or create a faculty
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId = "" {
                // Create a simple faculty
                Set faculty = ##class(University.Faculty).%New()
                Set faculty.Name = "Test Faculty"
                
                Set dean = ##class(University.Professor).%New()
                Set dean.Name = "Test Dean"
                Set dean.AcademicTitle = "PhD"
                Set dean.EmailAddress = "dean@test.edu"
                
                Set phone = ##class(University.Phone).%New()
                Set phone.Operator = "Test"
                Set phone.Number = "555-0000"
                Set dean.Phone = phone
                
                Set sc = dean.%Save()
                If $$$ISERR(sc) Quit sc
                
                Set faculty.Dean = dean
                Set sc = faculty.%Save()
                If $$$ISERR(sc) Quit sc
                
                Set facultyId = faculty.%Id()
        }
        
        Set faculty = ##class(University.Faculty).%OpenId(facultyId)
        
        // Create 3 test departments
        For i = 1:1:3 {
                Set dept = ##class(University.Department).%New()
                Set dept.Name = "Test Department " _ i
                Set dept.Head = faculty.Dean
                Set dept.Faculty = faculty
                Set sc = dept.%Save()
                If $$$ISERR(sc) {
                        Write "Error: ", $System.Status.GetErrorText(sc), !
                        Continue
                }
                Write "  ✓ Created: ", dept.Name, !
        }
        
        Write !, "Quick test data created!", !
        Quit $$$OK
}

}
