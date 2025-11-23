Class University.Faculty Extends %Persistent
{

Property Name As %String [ Required ];

Index NameIndex On Name [ Unique ];

Property Dean As University.Professor [ Required ];

/// Query to find faculties by name pattern (with argument)
Query FindByNamePattern(pattern As %String) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Name, Dean->Name As DeanName
    FROM University.Faculty
    WHERE Name %STARTSWITH :pattern
    ORDER BY Name
}

/// COS-based query to get all faculties with department count
Query GetAllWithDepartmentCount() As %Query(ROWSPEC = "ID:%Integer,Name:%String,DeanName:%String,DeptCount:%Integer") [ SqlProc ]
{
}

Property Groups As list Of University.Group;

Property Courses As list Of University.Course;

Relationship Departments As University.Department [ Cardinality = children, Inverse = Faculty ];

/// COS-based query implementation
ClassMethod GetAllWithDepartmentCountExecute(ByRef qHandle As %Binary) As %Status
{
        Set qHandle = ""
        Quit $$$OK
}

ClassMethod GetAllWithDepartmentCountFetch(ByRef qHandle As %Binary, ByRef Row As %List, ByRef AtEnd As %Integer = 0) As %Status [ PlaceAfter = GetAllWithDepartmentCountExecute ]
{
        Set AtEnd = 1
        Set Row = ""
        
        If qHandle = "" {
                Set qHandle = $Order(^University.FacultyD(""))
        }
        
        If qHandle '= "" {
                Set faculty = ##class(University.Faculty).%OpenId(qHandle)
                If $IsObject(faculty) {
                        // Count departments using implicit join
                        Set deptCount = 0
                        Set deptId = ""
                        For {
                                Set deptId = $Order(^University.DepartmentD(deptId))
                                Quit:deptId=""
                                Set dept = ##class(University.Department).%OpenId(deptId)
                                If $IsObject(dept) && (dept.Faculty = faculty) {
                                        Set deptCount = deptCount + 1
                                }
                        }
                        Set Row = $ListBuild(faculty.%Id(), faculty.Name, faculty.Dean.Name, deptCount)
                        Set qHandle = $Order(^University.FacultyD(qHandle))
                        Set AtEnd = 0
                } Else {
                        Set qHandle = $Order(^University.FacultyD(qHandle))
                        If qHandle = "" {
                                Set AtEnd = 1
                        } Else {
                                Set AtEnd = 0
                        }
                }
        }
        
        Quit $$$OK
}

ClassMethod GetAllWithDepartmentCountClose(ByRef qHandle As %Binary) As %Status [ PlaceAfter = GetAllWithDepartmentCountFetch ]
{
        Set qHandle = ""
        Quit $$$OK
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetFacultyWithDeanInfo(facultyId As %Integer) As %Status
{
        &sql(SELECT Name, Dean->Name, Dean->AcademicTitle
             INTO :name, :deanName, :deanTitle
             FROM University.Faculty
             WHERE %ID = :facultyId)
        
        If SQLCODE = 0 {
                Write "Faculty: ", name, !
                Write "Dean: ", deanName, !
                Write "Dean Title: ", deanTitle, !
        } Else {
                Write "Faculty not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetFacultiesByDeanTitle(titlePattern As %String) As %Status
{
        Set sql = "SELECT %ID, Name, Dean->Name As DeanName, Dean->AcademicTitle As DeanTitle " _
                  "FROM University.Faculty " _
                  "WHERE Dean->AcademicTitle LIKE ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute("%"_titlePattern_"%")
                Write "Faculties with Dean Title containing '", titlePattern, "':", !
                While result.%Next() {
                        Write "  ID: ", result.%Get("ID"), " - ", result.%Get("Name"), !
                        Write "    Dean: ", result.%Get("DeanName"), " (", result.%Get("DeanTitle"), ")", !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllFacultiesWithDepartments() As %Status
{
        &sql(DECLARE C1 CURSOR FOR
             SELECT %ID, Name, Dean->Name As DeanName,
                    (SELECT COUNT(*) FROM University.Department WHERE Faculty = University.Faculty.%ID) As DeptCount
             FROM University.Faculty
             ORDER BY Name)
        
        &sql(OPEN C1)
        
        Write "Faculties with Department Counts:", !
        For {
                &sql(FETCH C1 INTO :id, :name, :deanName, :deptCount)
                Quit:(SQLCODE '= 0)
                Write "  ", name, " (ID: ", id, ")", !
                Write "    Dean: ", deanName, !
                Write "    Departments: ", deptCount, !
        }
        
        &sql(CLOSE C1)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetFacultiesByDepartmentCount(minDepts As %Integer) As %Status
{
        Set sql = "SELECT %ID, Name, Dean->Name As DeanName, " _
                  "(SELECT COUNT(*) FROM University.Department WHERE Faculty = University.Faculty.%ID) As DeptCount " _
                  "FROM University.Faculty " _
                  "WHERE (SELECT COUNT(*) FROM University.Department WHERE Faculty = University.Faculty.%ID) >= ? " _
                  "ORDER BY DeptCount DESC"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(minDepts)
                Write "Faculties with at least ", minDepts, " departments:", !
                While result.%Next() {
                        Write "  ", result.%Get("Name"), " - ", result.%Get("DeptCount"), " departments", !
                        Write "    Dean: ", result.%Get("DeanName"), !
                }
        }
        
        Quit $$$OK
}

Storage Default
{
<Data name="FacultyDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Dean</Value>
</Value>
<Value name="4">
<Value>Groups</Value>
</Value>
<Value name="5">
<Value>Courses</Value>
</Value>
<Value name="6">
<Value>Departments</Value>
</Value>
</Data>
<DataLocation>^University.FacultyD</DataLocation>
<DefaultData>FacultyDefaultData</DefaultData>
<IdLocation>^University.FacultyD</IdLocation>
<IndexLocation>^University.FacultyI</IndexLocation>
<StreamLocation>^University.FacultyS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
