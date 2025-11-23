Class University.Department Extends %Persistent
{

Property Name As %String;

Property Head As University.Professor;

Relationship Faculty As University.Faculty [ Cardinality = parent, Inverse = Departments ];
Relationship Professors As University.Professor [ Cardinality = many, Inverse = Department ];

/// Query to find departments by faculty (with argument)
Query FindByFaculty(facultyId As %Integer) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, Head->Name As HeadName, Faculty->Name As FacultyName
    FROM University.Department
    WHERE Faculty = :facultyId
    ORDER BY Name
}

/// Query to get departments with professor count
Query GetAllWithProfessorCount() As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, Head->Name As HeadName, Faculty->Name As FacultyName,
           (SELECT COUNT(*) FROM University.Professor WHERE Department = University.Department.%ID) As ProfessorCount
    FROM University.Department
    ORDER BY Name
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetDepartmentInfo(deptId As %Integer) As %Status
{
        &sql(SELECT Name, Head->Name, Head->AcademicTitle, Faculty->Name
             INTO :name, :headName, :headTitle, :facultyName
             FROM University.Department
             WHERE %ID = :deptId)
        
        If SQLCODE = 0 {
                Write "Department: ", name, !
                Write "Head: ", headName, " (", headTitle, ")", !
                Write "Faculty: ", facultyName, !
        } Else {
                Write "Department not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetDepartmentsByFaculty(facultyName As %String) As %Status
{
        Set sql = "SELECT %ID, Name, Head->Name As HeadName " _
                  "FROM University.Department " _
                  "WHERE Faculty->Name = ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(facultyName)
                Write "Departments in Faculty '", facultyName, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), !
                        Write "    Head: ", result.%Get("HeadName"), !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllDepartmentsWithDetails() As %Status
{
        &sql(DECLARE C5 CURSOR FOR
             SELECT %ID, Name, Head->Name As HeadName, Faculty->Name As FacultyName,
                    (SELECT COUNT(*) FROM University.Professor WHERE Department = University.Department.%ID) As ProfCount
             FROM University.Department
             ORDER BY Name)
        
        &sql(OPEN C5)
        
        Write "All Departments with Details:", !
        For {
                &sql(FETCH C5 INTO :id, :name, :headName, :facultyName, :profCount)
                Quit:(SQLCODE '= 0)
                Write "  ", name, " (ID: ", id, ")", !
                Write "    Head: ", headName, !
                Write "    Faculty: ", facultyName, !
                Write "    Professors: ", profCount, !
        }
        
        &sql(CLOSE C5)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetDepartmentsByProfessorCount(minProfs As %Integer) As %Status
{
        Set sql = "SELECT %ID, Name, Head->Name As HeadName, Faculty->Name As FacultyName, " _
                  "(SELECT COUNT(*) FROM University.Professor WHERE Department = University.Department.%ID) As ProfCount " _
                  "FROM University.Department " _
                  "WHERE (SELECT COUNT(*) FROM University.Professor WHERE Department = University.Department.%ID) >= ? " _
                  "ORDER BY ProfCount DESC"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(minProfs)
                Write "Departments with at least ", minProfs, " professors:", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " - ", result.%Get("ProfCount"), " professors", !
                        Write "    Head: ", result.%Get("HeadName"), !
                        Write "    Faculty: ", result.%Get("FacultyName"), !
                }
        }
        
        Quit $$$OK
}

Storage Default
{
<Data name="DepartmentDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Head</Value>
</Value>
<Value name="4">
<Value>Faculty</Value>
</Value>
<Value name="5">
<Value>Professors</Value>
</Value>
</Data>
<DataLocation>^University.DepartmentD</DataLocation>
<DefaultData>DepartmentDefaultData</DefaultData>
<IdLocation>^University.DepartmentD</IdLocation>
<IndexLocation>^University.DepartmentI</IndexLocation>
<StreamLocation>^University.DepartmentS</StreamLocation>
<Type>%Storage.Persistent</Type>
}


}
