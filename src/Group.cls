Class University.Group Extends %Persistent
{

Property Code As %String [ Required ];

Index CodeIndex On Code [ Unique ];

Property Curator As University.Professor;

Property Faculty As University.Faculty;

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
