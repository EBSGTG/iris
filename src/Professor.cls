Class University.Professor Extends University.Person
{

Property AcademicTitle As %String;

Property Bio As %String;

Property Courses As list Of University.Course;

Storage Default
{
<Data name="ProfessorDefaultData">
<Subscript>"Professor"</Subscript>
<Value name="1">
<Value>AcademicTitle</Value>
</Value>
<Value name="2">
<Value>Bio</Value>
</Value>
<Value name="3">
<Value>Faculty</Value>
</Value>
<Value name="4">
<Value>Courses</Value>
</Value>
<Value name="5">
<Value>Department</Value>
</Value>
</Data>
<DefaultData>ProfessorDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

Relationship Department As University.Department [ Cardinality = one, Inverse = Professors ];

Index DepartmentIndex On Department;

/// Query to find professors by department (with argument)
Query FindByDepartment(deptId As %Integer) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, AcademicTitle, Department->Name As DepartmentName, Department->Faculty->Name As FacultyName
    FROM University.Professor
    WHERE Department = :deptId
    ORDER BY Name
}

/// COS-based query to get all professors with course count
Query GetAllWithCourseCount() As %Query(ROWSPEC = "ID:%Integer,Name:%String,Title:%String,DeptName:%String,CourseCount:%Integer") [ SqlProc ]
{
}

/// COS-based query implementation
ClassMethod GetAllWithCourseCountExecute(ByRef qHandle As %Binary) As %Status
{
        Set qHandle = ""
        Quit $$$OK
}

ClassMethod GetAllWithCourseCountFetch(ByRef qHandle As %Binary, ByRef Row As %List, ByRef AtEnd As %Integer = 0) As %Status [ PlaceAfter = GetAllWithCourseCountExecute ]
{
        Set AtEnd = 1
        Set Row = ""
        
        If qHandle = "" {
                Set qHandle = $Order(^University.ProfessorD(""))
        }
        
        If qHandle '= "" {
                Set professor = ##class(University.Professor).%OpenId(qHandle)
                If $IsObject(professor) {
                        // Count courses using relationship
                        Set courseCount = 0
                        If $IsObject(professor.Department) {
                                Set courseId = ""
                                For {
                                        Set courseId = $Order(^University.CourseD(courseId))
                                        Quit:courseId=""
                                        Set course = ##class(University.Course).%OpenId(courseId)
                                        If $IsObject(course) && (course.Professor = professor) {
                                                Set courseCount = courseCount + 1
                                        }
                                }
                        }
                        Set deptName = $Select($IsObject(professor.Department): professor.Department.Name, 1: "")
                        Set Row = $ListBuild(professor.%Id(), professor.Name, professor.AcademicTitle, deptName, courseCount)
                        Set qHandle = $Order(^University.ProfessorD(qHandle))
                        Set AtEnd = 0
                } Else {
                        Set qHandle = $Order(^University.ProfessorD(qHandle))
                        If qHandle = "" {
                                Set AtEnd = 1
                        } Else {
                                Set AtEnd = 0
                        }
                }
        }
        
        Quit $$$OK
}

ClassMethod GetAllWithCourseCountClose(ByRef qHandle As %Binary) As %Status [ PlaceAfter = GetAllWithCourseCountFetch ]
{
        Set qHandle = ""
        Quit $$$OK
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetProfessorInfo(profId As %Integer) As %Status
{
        &sql(SELECT Name, AcademicTitle, Department->Name, Department->Faculty->Name
             INTO :name, :title, :deptName, :facultyName
             FROM University.Professor
             WHERE %ID = :profId)
        
        If SQLCODE = 0 {
                Write "Professor: ", name, !
                Write "Title: ", title, !
                Write "Department: ", deptName, !
                Write "Faculty: ", facultyName, !
        } Else {
                Write "Professor not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetProfessorsByFaculty(facultyName As %String) As %Status
{
        Set sql = "SELECT %ID, Name, AcademicTitle, Department->Name As DepartmentName " _
                  "FROM University.Professor " _
                  "WHERE Department->Faculty->Name = ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(facultyName)
                Write "Professors in Faculty '", facultyName, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " (", result.%Get("AcademicTitle"), ")", !
                        Write "    Department: ", result.%Get("DepartmentName"), !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllProfessorsWithDetails() As %Status
{
        &sql(DECLARE C6 CURSOR FOR
             SELECT %ID, Name, AcademicTitle, Department->Name As DepartmentName, Department->Faculty->Name As FacultyName
             FROM University.Professor
             ORDER BY Name)
        
        &sql(OPEN C6)
        
        Write "All Professors with Details:", !
        For {
                &sql(FETCH C6 INTO :id, :name, :title, :deptName, :facultyName)
                Quit:(SQLCODE '= 0)
                Write "  ", name, " (ID: ", id, ")", !
                Write "    Title: ", title, !
                Write "    Department: ", deptName, " - ", facultyName, !
        }
        
        &sql(CLOSE C6)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetProfessorsByDepartment(deptName As %String) As %Status
{
        Set sql = "SELECT %ID, Name, AcademicTitle, Department->Faculty->Name As FacultyName " _
                  "FROM University.Professor " _
                  "WHERE Department->Name = ? " _
                  "ORDER BY Name"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(deptName)
                Write "Professors in Department '", deptName, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " (", result.%Get("AcademicTitle"), ")", !
                        Write "    Faculty: ", result.%Get("FacultyName"), !
                }
        }
        
        Quit $$$OK
}

}
