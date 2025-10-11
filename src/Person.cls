/// Abstract base class for all people in the university system
Class Person [ Abstract ]
{
    /// Person's full name
    Property Name As %String [ Required ];

    /// Person's birth date
    Property BirthDate As %Date;

    /// Person's email address
    Property Email As %String [ Required ];

    /// Person's phone number
    Property Phone As %String;

    /// Calculate person's age based on birth date
    Method GetAge() As %Integer
    {
        If ..BirthDate = "" Return ""
        Set today = +$Horolog
        Set birth = ..BirthDate
        Set age = $Piece(today,",",1) - $Piece(birth,",",1)
        Return age
    }

    /// Get full name (can be overridden in subclasses)
    Method GetFullName() As %String
    {
        Return ..Name
    }
}
