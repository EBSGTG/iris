Class University.Group Extends %Persistent
{

Property Code As %String [ Required ];

Index CodeIndex On Code [ IDKEY ];

Property Curator As University.Professor;

Property Faculty As University.Faculty;

/// Query to find groups by faculty (with argument)
Query FindByFaculty(facultyId As %Integer) As %SQLQuery(CONTAINID = 1)
{
    SELECT Code, Curator->Name As CuratorName, Faculty->Name As FacultyName
    FROM University."Group"
    WHERE Faculty = :facultyId
    ORDER BY Code
}

/// Query to get all groups with student count
Query GetAllWithStudentCount() As %SQLQuery(CONTAINID = 1)
{
    SELECT Code, Curator->Name As CuratorName, Faculty->Name As FacultyName,
           (SELECT COUNT(*) FROM University.Student WHERE "Group" = University."Group".Code) As StudentCount
    FROM University."Group"
    ORDER BY Code
}

/// Method using embedded SQL (simple) with implicit join
ClassMethod GetGroupInfo(groupCode As %String) As %Status
{
        &sql(SELECT Code, Curator->Name, Curator->AcademicTitle, Faculty->Name
             INTO :code, :curatorName, :curatorTitle, :facultyName
             FROM University."Group"
             WHERE Code = :groupCode)
        
        If SQLCODE = 0 {
                Write "Group Code: ", code, !
                Write "Curator: ", curatorName, " (", curatorTitle, ")", !
                Write "Faculty: ", facultyName, !
        } Else {
                Write "Group not found", !
        }
        
        Quit $$$OK
}

/// Method using dynamic SQL (simple) with implicit join
ClassMethod GetGroupsByCuratorTitle(titlePattern As %String) As %Status
{
        Set sql = "SELECT Code, Curator->Name As CuratorName, Curator->AcademicTitle As CuratorTitle, " _
                  "Faculty->Name As FacultyName " _
                  "FROM University.""Group"" " _
                  "WHERE Curator->AcademicTitle LIKE ?"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute("%"_titlePattern_"%")
                Write "Groups with Curator Title containing '", titlePattern, "':", !
                While result.%Next() {
                        Write "  ", result.%Get("Code"), " - ", result.%Get("CuratorName"), !
                        Write "    Faculty: ", result.%Get("FacultyName"), !
                }
        }
        
        Quit $$$OK
}

/// Method using embedded SQL (cursor) with implicit join
ClassMethod ListAllGroupsWithDetails() As %Status
{
        &sql(DECLARE C2 CURSOR FOR
             SELECT Code, Curator->Name As CuratorName, Faculty->Name As FacultyName,
                    (SELECT COUNT(*) FROM University.Student WHERE "Group" = University."Group".Code) As StudentCount
             FROM University."Group"
             ORDER BY Code)
        
        &sql(OPEN C2)
        
        Write "All Groups with Details:", !
        For {
                &sql(FETCH C2 INTO :code, :curatorName, :facultyName, :studentCount)
                Quit:(SQLCODE '= 0)
                Write "  ", code, " - ", studentCount, " students", !
                Write "    Curator: ", curatorName, !
                Write "    Faculty: ", facultyName, !
        }
        
        &sql(CLOSE C2)
        
        Quit $$$OK
}

/// Method using dynamic SQL (cursor) with implicit join
ClassMethod GetGroupsByStudentCount(minStudents As %Integer) As %Status
{
        Set sql = "SELECT Code, Curator->Name As CuratorName, Faculty->Name As FacultyName, " _
                  "(SELECT COUNT(*) FROM University.Student WHERE ""Group"" = University.""Group"".Code) As StudentCount " _
                  "FROM University.""Group"" " _
                  "WHERE (SELECT COUNT(*) FROM University.Student WHERE ""Group"" = University.""Group"".Code) >= ? " _
                  "ORDER BY StudentCount DESC"
        
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare(sql)
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute(minStudents)
                Write "Groups with at least ", minStudents, " students:", !
                While result.%Next() {
                        Write "  ", result.%Get("Code"), " - ", result.%Get("StudentCount"), " students", !
                        Write "    Curator: ", result.%Get("CuratorName"), !
                        Write "    Faculty: ", result.%Get("FacultyName"), !
                }
        }
        
        Quit $$$OK
}

/// Trigger: Update timestamp when group is modified
Trigger OnUpdate [ Event = UPDATE, Time = AFTER ]
{
        // Log the update - {Code} is the Code property value
        Set ^University.GroupUpdateLog($ZDateTime($Horolog, 3), {Code}) = $ZDateTime($Horolog, 3)
        Quit
}

Storage Default
{
<Data name="GroupDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Code</Value>
</Value>
<Value name="3">
<Value>Curator</Value>
</Value>
<Value name="4">
<Value>Faculty</Value>
</Value>
</Data>
<DataLocation>^University.GroupD</DataLocation>
<DefaultData>GroupDefaultData</DefaultData>
<IdLocation>^University.GroupD</IdLocation>
<IndexLocation>^University.GroupI</IndexLocation>
<StreamLocation>^University.GroupS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
