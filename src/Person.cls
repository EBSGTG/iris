Class University.Person Extends %Persistent [ Abstract ]
{

Property Name As %String;

Property Phone As Phone;

Property EmailAddress As %String;

Property Avatar As %Stream.GlobalBinary;

Property DisplayName As %String [ Calculated, SqlComputeCode = { Set {DisplayName} = {Name} _ " (" _ $Select({EmailAddress} '= "": {EmailAddress}, 1: "No Email") _ ")" }, SqlComputed ];

Method DisplayNameGet() As %String
{
        If (..Name = "") {
                Return "Unknown Person"
        }
        If (..EmailAddress '= "") {
                Return ..Name _ " (" _ ..EmailAddress _ ")"
        }
        Return ..Name _ " (No Email)"
}

Storage Default
{
<Data name="PersonDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Phone</Value>
</Value>
<Value name="4">
<Value>EmailAddress</Value>
</Value>
<Value name="5">
<Value>Avatar</Value>
</Value>
</Data>
<DataLocation>^University.PersonD</DataLocation>
<DefaultData>PersonDefaultData</DefaultData>
<IdLocation>^University.PersonD</IdLocation>
<IndexLocation>^University.PersonI</IndexLocation>
<StreamLocation>^University.PersonS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
