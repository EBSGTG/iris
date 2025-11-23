Class University.Student Extends University.Person
{

Property Courses As array Of University.Course;

Property Group As University.Group;

/// Query to find students by group code (with argument)
Query FindByGroup(groupCode As %String) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, EmailAddress, "Group"->Code As GroupCode, "Group"->Faculty->Name As FacultyName
    FROM University.Student
    WHERE "Group" = :groupCode
    ORDER BY Name
}

/// Query to get students with course count
Query GetAllWithCourseCount() As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, EmailAddress, "Group"->Code As GroupCode,
           (SELECT COUNT(*) FROM University.Course WHERE Participants = University.Student.%ID) As CourseCount
    FROM University.Student
    ORDER BY Name
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetStudentInfo(studentId As %Integer) As %Status
{
        &sql(SELECT Name, EmailAddress, "Group"->Code, "Group"->Faculty->Name
             INTO :name, :email, :groupCode, :facultyName
             FROM University.Student
             WHERE %ID = :studentId)
        
        If SQLCODE = 0 {
                Write "Student: ", name, !
                Write "Email: ", email, !
                Write "Group: ", groupCode, !
                Write "Faculty: ", facultyName, !
        } Else {
                Write "Student not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetStudentsByFaculty(facultyName As %String) As %Status
{
        Set sql = "SELECT %ID, Name, EmailAddress, ""Group""->Code As GroupCode " _
                  "FROM University.Student " _
                  "WHERE ""Group""->Faculty->Name = ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(facultyName)
                Write "Students in Faculty '", facultyName, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " (", result.%Get("EmailAddress"), ")", !
                        Write "    Group: ", result.%Get("GroupCode"), !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllStudentsWithGroupInfo() As %Status
{
        &sql(DECLARE C3 CURSOR FOR
             SELECT %ID, Name, EmailAddress, "Group"->Code As GroupCode, "Group"->Faculty->Name As FacultyName
             FROM University.Student
             ORDER BY Name)
        
        &sql(OPEN C3)
        
        Write "All Students with Group Information:", !
        For {
                &sql(FETCH C3 INTO :id, :name, :email, :groupCode, :facultyName)
                Quit:(SQLCODE '= 0)
                Write "  ", name, " (ID: ", id, ")", !
                Write "    Email: ", email, !
                Write "    Group: ", groupCode, " - ", facultyName, !
        }
        
        &sql(CLOSE C3)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetStudentsByGroupCode(groupCode As %String) As %Status
{
        Set sql = "SELECT %ID, Name, EmailAddress, ""Group""->Faculty->Name As FacultyName " _
                  "FROM University.Student " _
                  "WHERE ""Group"" = ? " _
                  "ORDER BY Name"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(groupCode)
                Write "Students in Group '", groupCode, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " (", result.%Get("EmailAddress"), ")", !
                        Write "    Faculty: ", result.%Get("FacultyName"), !
                }
        }
        
        Quit $$$OK
}

Storage Default
{
<Data name="StudentDefaultData">
<Subscript>"Student"</Subscript>
<Value name="1">
<Value>Courses</Value>
</Value>
<Value name="2">
<Value>Group</Value>
</Value>
<Value name="3">
<Value>Cour</Value>
</Value>
</Data>
<DefaultData>StudentDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}
