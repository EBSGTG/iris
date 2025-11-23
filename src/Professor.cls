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

}
