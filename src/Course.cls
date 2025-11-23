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
