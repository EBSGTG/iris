Class University.Department Extends %Persistent
{

Property Name As %String;

Property Head As University.Professor;

Relationship Faculty As University.Faculty [ Cardinality = parent, Inverse = Departments ];
Relationship Professors As University.Professor [ Cardinality = many, Inverse = Department ];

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
