/// Staff class extending Person
Class Staff Extends Person
{
    /// Staff ID
    Property StaffID As %String [ Required ];

    /// Staff position/title
    Property Position As %String;

    /// Date staff was hired
    Property HireDate As %Date;

    /// Staff resume as character stream
    Property Resume As %Stream.GlobalCharacter;

    /// Reference to department (many-to-one relationship)
    Property Department As Department;

    /// Perform work duties
    Method Work() As %Boolean
    {
        Write !,"Staff member ",..Name," is performing work duties as ",..Position
        Return 1
    }

    /// Calculate years of service
    Method GetYearsOfService() As %Integer
    {
        If ..HireDate = "" Return 0
        Set today = +$Horolog
        Set hire = ..HireDate
        Set years = $Piece(today,",",1) - $Piece(hire,",",1)
        Set years = years / 365.25  ; Account for leap years
        Return $Justify(years,0,0)
    }

    /// Override GetFullName to include Staff title
    Method GetFullName() As %String
    {
        Return ..Name _ " - " _ ..Position _ " (ID: " _ ..StaffID _ ")"
    }

    /// Index for StaffID
    Index StaffIDIndex On StaffID [ Unique ];

    /// Index for Department
    Index DepartmentIndex On Department;
}
