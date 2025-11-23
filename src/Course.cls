Class University.Course Extends %Persistent
{

Property Title As %String;

Property Professor As University.Professor;

Property Participants As list Of University.Student;

Property Credits As %Integer;

Property FullTitle As %String [ Calculated ];

Method FullTitleGet() As %String
{
        Return ..Title _ " by " _ $Select(..Professor '= "": ..Professor.Name, 1: "Unknown Professor")
}

/// Query to find courses by professor (with argument)
Query FindByProfessor(professorId As %Integer) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Title, Credits, Professor->Name As ProfessorName, Professor->Department->Name As DepartmentName
    FROM University.Course
    WHERE Professor = :professorId
    ORDER BY Title
}

/// Query to get courses with participant count
Query GetAllWithParticipantCount() As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Title, Credits, Professor->Name As ProfessorName,
           (SELECT COUNT(*) FROM University.Student WHERE Courses = University.Course.%ID) As ParticipantCount
    FROM University.Course
    ORDER BY Title
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetCourseInfo(courseId As %Integer) As %Status
{
        &sql(SELECT Title, Credits, Professor->Name, Professor->Department->Name, Professor->Department->Faculty->Name
             INTO :title, :credits, :profName, :deptName, :facultyName
             FROM University.Course
             WHERE %ID = :courseId)
        
        If SQLCODE = 0 {
                Write "Course: ", title, !
                Write "Credits: ", credits, !
                Write "Professor: ", profName, !
                Write "Department: ", deptName, !
                Write "Faculty: ", facultyName, !
        } Else {
                Write "Course not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetCoursesByDepartment(deptName As %String) As %Status
{
        Set sql = "SELECT %ID, Title, Credits, Professor->Name As ProfessorName " _
                  "FROM University.Course " _
                  "WHERE Professor->Department->Name = ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(deptName)
                Write "Courses in Department '", deptName, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Title"), " (", result.%Get("Credits"), " credits)", !
                        Write "    Professor: ", result.%Get("ProfessorName"), !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllCoursesWithDetails() As %Status
{
        &sql(DECLARE C4 CURSOR FOR
             SELECT %ID, Title, Credits, Professor->Name As ProfessorName,
                    Professor->Department->Name As DepartmentName,
                    Professor->Department->Faculty->Name As FacultyName
             FROM University.Course
             ORDER BY Title)
        
        &sql(OPEN C4)
        
        Write "All Courses with Details:", !
        For {
                &sql(FETCH C4 INTO :id, :title, :credits, :profName, :deptName, :facultyName)
                Quit:(SQLCODE '= 0)
                Write "  ", title, " (", credits, " credits)", !
                Write "    Professor: ", profName, !
                Write "    Department: ", deptName, " - ", facultyName, !
        }
        
        &sql(CLOSE C4)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetCoursesByCredits(minCredits As %Integer) As %Status
{
        Set sql = "SELECT %ID, Title, Credits, Professor->Name As ProfessorName, " _
                  "Professor->Department->Name As DepartmentName " _
                  "FROM University.Course " _
                  "WHERE Credits >= ? " _
                  "ORDER BY Credits DESC"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(minCredits)
                Write "Courses with at least ", minCredits, " credits:", !
                While result.%Next() {
                        Write "  ", result.%Get("Title"), " (", result.%Get("Credits"), " credits)", !
                        Write "    Professor: ", result.%Get("ProfessorName"), !
                        Write "    Department: ", result.%Get("DepartmentName"), !
                }
        }
        
        Quit $$$OK
}

Storage Default
{
<Data name="CourseDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Title</Value>
</Value>
<Value name="3">
<Value>Professor</Value>
</Value>
<Value name="4">
<Value>Participants</Value>
</Value>
<Value name="5">
<Value>Credits</Value>
</Value>
</Data>
<DataLocation>^University.CourseD</DataLocation>
<DefaultData>CourseDefaultData</DefaultData>
<IdLocation>^University.CourseD</IdLocation>
<IndexLocation>^University.CourseI</IndexLocation>
<StreamLocation>^University.CourseS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
