Class University.Student Extends University.Person
{

Property Courses As array Of University.Course;

Property Group As University.Group;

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
