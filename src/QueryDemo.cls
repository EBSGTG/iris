Class University.QueryDemo Extends %RegisteredObject
{

/// Demonstrate all queries and SQL methods
ClassMethod RunAllDemonstrations() As %Status
{
        Write !, "========================================", !
        Write "     QUERY AND SQL DEMONSTRATIONS", !
        Write "========================================", !
        Write !
        
        Do ..DemonstrateQueries()
        Write !
        Do ..DemonstrateEmbeddedSQL()
        Write !
        Do ..DemonstrateDynamicSQL()
        Write !
        Do ..DemonstrateCursors()
        Write !
        Do ..DemonstrateTrigger()
        Write !
        Do ..DemonstrateIDKEY()
        
        Quit $$$OK
}

/// Demonstrate SQL queries
ClassMethod DemonstrateQueries() As %Status
{
        Write "PART 1: SQL QUERIES", !
        Write "----------------------------------------", !
        Write !
        
        Write "1. Faculty Query with Argument:", !
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%PrepareClassQuery("University.Faculty", "FindByNamePattern")
        If $$$ISOK(sc) {
                Set result = statement.%Execute("Faculty of")
                While result.%Next() {
                        Write "   ID: ", result.%Get("ID"), " - ", result.%Get("Name"), !
                }
        }
        Write !
        
        Write "2. Group Query with Argument:", !
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId '= "" {
                Set statement = ##class(%SQL.Statement).%New()
                Set sc = statement.%PrepareClassQuery("University.Group", "FindByFaculty")
                If $$$ISOK(sc) {
                        Set result = statement.%Execute(facultyId)
                        While result.%Next() {
                                Write "   Code: ", result.%Get("Code"), " - Curator: ", result.%Get("CuratorName"), !
                        }
                }
        }
        Write !
        
        Write "3. Student Query with Argument:", !
        Set groupCode = $Order(^University.GroupD(""))
        If groupCode '= "" {
                Set statement = ##class(%SQL.Statement).%New()
                Set sc = statement.%PrepareClassQuery("University.Student", "FindByGroup")
                If $$$ISOK(sc) {
                        Set result = statement.%Execute(groupCode)
                        While result.%Next() {
                                Write "   ", result.%Get("Name"), " - Group: ", result.%Get("GroupCode"), !
                        }
                }
        }
        Write !
        
        Quit $$$OK
}

/// Demonstrate embedded SQL methods
ClassMethod DemonstrateEmbeddedSQL() As %Status
{
        Write "PART 2: EMBEDDED SQL (SIMPLE)", !
        Write "----------------------------------------", !
        Write !
        
        Write "1. Get Faculty Info:", !
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId '= "" {
                Do ##class(University.Faculty).GetFacultyWithDeanInfo(facultyId)
        }
        Write !
        
        Write "2. Get Group Info:", !
        Set groupCode = $Order(^University.GroupD(""))
        If groupCode '= "" {
                Do ##class(University.Group).GetGroupInfo(groupCode)
        }
        Write !
        
        Write "3. Get Student Info:", !
        Set studentId = $Order(^University.StudentD(""))
        If studentId '= "" {
                Do ##class(University.Student).GetStudentInfo(studentId)
        }
        Write !
        
        Quit $$$OK
}

/// Demonstrate dynamic SQL methods
ClassMethod DemonstrateDynamicSQL() As %Status
{
        Write "PART 3: DYNAMIC SQL (SIMPLE)", !
        Write "----------------------------------------", !
        Write !
        
        Write "1. Faculties by Dean Title:", !
        Do ##class(University.Faculty).GetFacultiesByDeanTitle("PhD")
        Write !
        
        Write "2. Groups by Curator Title:", !
        Do ##class(University.Group).GetGroupsByCuratorTitle("PhD")
        Write !
        
        Write "3. Students by Faculty:", !
        Set facultyId = $Order(^University.FacultyD(""))
        If facultyId '= "" {
                Set faculty = ##class(University.Faculty).%OpenId(facultyId)
                If $IsObject(faculty) {
                        Do ##class(University.Student).GetStudentsByFaculty(faculty.Name)
                }
        }
        Write !
        
        Quit $$$OK
}

/// Demonstrate cursor-based methods
ClassMethod DemonstrateCursors() As %Status
{
        Write "PART 4: CURSOR-BASED SQL", !
        Write "----------------------------------------", !
        Write !
        
        Write "1. Embedded SQL Cursor - All Faculties:", !
        Do ##class(University.Faculty).ListAllFacultiesWithDepartments()
        Write !
        
        Write "2. Dynamic SQL Cursor - Faculties by Department Count:", !
        Do ##class(University.Faculty).GetFacultiesByDepartmentCount(1)
        Write !
        
        Write "3. Embedded SQL Cursor - All Groups:", !
        Do ##class(University.Group).ListAllGroupsWithDetails()
        Write !
        
        Write "4. Embedded SQL Cursor - All Courses:", !
        Do ##class(University.Course).ListAllCoursesWithDetails()
        Write !
        
        Quit $$$OK
}

/// Demonstrate trigger
ClassMethod DemonstrateTrigger() As %Status
{
        Write "PART 5: TRIGGER DEMONSTRATION", !
        Write "----------------------------------------", !
        Write !
        
        Write "Trigger: Group OnUpdate trigger logs updates", !
        Write !
        
        // Find a group to update
        Set groupCode = $Order(^University.GroupD(""))
        If groupCode '= "" {
                Set group = ##class(University.Group).%OpenId(groupCode)
                If $IsObject(group) {
                        Write "Before update - Group Code: ", group.Code, !
                        Write "Trigger log entries before: ", $Data(^University.GroupUpdateLog), !
                        Write !
                        
                        // Update the group to trigger the trigger
                        Set group.Curator = group.Curator  // Simple update to trigger
                        Set sc = group.%Save()
                        
                        If $$$ISOK(sc) {
                                Write "Group updated successfully", !
                                Write "Trigger log entries after: ", $Data(^University.GroupUpdateLog), !
                                Write !
                                
                                // Show trigger log entries
                                Write "Trigger Log Entries:", !
                                Set key = ""
                                Set count = 0
                                For {
                                        Set key = $Order(^University.GroupUpdateLog(key))
                                        Quit:key=""
                                        Set count = count + 1
                                        If count <= 5 {
                                                Write "  ", key, " -> ", ^University.GroupUpdateLog(key), !
                                        }
                                }
                                Write "  ... (", count, " total entries)", !
                        }
                }
        } Else {
                Write "No groups found to demonstrate trigger", !
        }
        
        Write !
        
        Quit $$$OK
}

/// Demonstrate IDKEY change
ClassMethod DemonstrateIDKEY() As %Status
{
        Write "PART 6: IDKEY DEMONSTRATION", !
        Write "----------------------------------------", !
        Write !
        
        Write "Group class now uses Code as IDKEY instead of Unique index", !
        Write !
        
        Write "Global Structure Change:", !
        Write "  Before (with Unique index): ^University.GroupD(id) = data", !
        Write "  After (with IDKEY): ^University.GroupD(code) = data", !
        Write !
        
        Write "Current Global Structure:", !
        Set code = ""
        Set count = 0
        For {
                Set code = $Order(^University.GroupD(code))
                Quit:code=""
                Set count = count + 1
                If count <= 5 {
                        Write "  ^University.GroupD(", code, ") = ", $Get(^University.GroupD(code)), !
                }
        }
        Write "  ... (", count, " total groups)", !
        Write !
        
        Write "Note: Groups are now accessed by Code directly:", !
        Set groupCode = $Order(^University.GroupD(""))
        If groupCode '= "" {
                Set group = ##class(University.Group).%OpenId(groupCode)
                If $IsObject(group) {
                        Write "  Group Code: ", group.Code, !
                        Write "  Accessed via: ##class(University.Group).%OpenId(""", groupCode, """)", !
                }
        }
        Write !
        
        Quit $$$OK
}

/// Create sample data and demonstrate IDKEY
ClassMethod CreateSampleDataAndShowIDKEY() As %Status
{
        Write !, "Creating sample data to demonstrate IDKEY...", !
        Write !
        
        // Clear existing data
        Do ##class(University.GenerateData).ClearAllTables()
        
        // Create a faculty
        Set phone = ##class(University.Phone).%New()
        Set phone.Operator = "Verizon"
        Set phone.Number = "555-IDKEY-001"
        
        Set faculty = ##class(University.Faculty).%New()
        Set faculty.Name = "Faculty of Engineering"
        Set faculty.Dean = ##class(University.Professor).%New()
        Set faculty.Dean.Name = "Dr. Test Dean"
        Set faculty.Dean.AcademicTitle = "PhD"
        Set faculty.Dean.Bio = "Test"
        Set faculty.Dean.Phone = phone
        Do faculty.Dean.%Save()
        Do faculty.%Save()
        
        // Create groups with specific codes to show IDKEY
        Write "Creating groups with specific codes (IDKEY):", !
        For i = 1:1:3 {
                Set group = ##class(University.Group).%New()
                Set group.Code = "GROUP"_i
                Set group.Curator = faculty.Dean
                Set group.Faculty = faculty
                Set sc = group.%Save()
                If $$$ISOK(sc) {
                        Write "  Created Group with Code: ", group.Code, !
                        Write "    Global: ^University.GroupD(", group.Code, ")", !
                }
        }
        Write !
        
        Write "Global Structure (IDKEY by Code):", !
        Set code = ""
        For {
                Set code = $Order(^University.GroupD(code))
                Quit:code=""
                Write "  ^University.GroupD(", code, ") exists", !
        }
        Write !
        
        Write "Accessing groups by Code (IDKEY):", !
        For i = 1:1:3 {
                Set group = ##class(University.Group).%OpenId("GROUP"_i)
                If $IsObject(group) {
                        Write "  Group ", i, ": Code = ", group.Code, " (accessed directly by Code)", !
                }
        }
        Write !
        
        Quit $$$OK
}

}
