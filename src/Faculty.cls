Class University.Faculty Extends %Persistent
{

Property Name As %String [ Required ];

Index NameIndex On Name [ Unique ];

Property Dean As University.Professor [ Required ];

Property Groups As list Of University.Group;

Property Courses As list Of University.Course;

Relationship Departments As University.Department [ Cardinality = children, Inverse = Faculty ];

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
