Class University.Phone Extends %SerialObject
{

Property Operator As %String;

Property Number As %String [ Required ];

Index NumberIndex On Number [ Unique ];

Storage Default
{
<Data name="PhoneDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Operator</Value>
</Value>
<Value name="3">
<Value>Number</Value>
</Value>
</Data>
<Data name="PhoneState">
<Value name="1">
<Value>Operator</Value>
</Value>
<Value name="2">
<Value>Number</Value>
</Value>
</Data>
<DataLocation>^University.PhoneD</DataLocation>
<DefaultData>PhoneDefaultData</DefaultData>
<IdLocation>^University.PhoneD</IdLocation>
<IndexLocation>^University.PhoneI</IndexLocation>
<State>PhoneState</State>
<StreamLocation>^University.PhoneS</StreamLocation>
<Type>%Storage.Serial</Type>
}

}
