/// Department class representing university departments
Class Department Extends %Persistent
{
    /// Department ID - required and unique
    Property DepartmentID As %String [ Required, Unique ];

    /// Department name with length constraints
    Property Name As %String(MINLEN = 3, MAXLEN = 50) [ Required ];

    /// Department budget with value constraints
    Property Budget As %Decimal(MINVAL = 0, MAXVAL = 1000000);

    /// Year department was founded
    Property FoundedYear As %Integer;

    /// Department description
    Property Description As %String;

    /// Department logo as binary stream
    Property Logo As %Stream.GlobalBinary;

    /// Relationship to students (one-to-many)
    Relationship Students As Student [ Cardinality = many, Inverse = Department ];

    /// Relationship to professors (one-to-many)
    Relationship Professors As Professor [ Cardinality = many, Inverse = Department ];

    /// Relationship to staff (one-to-many)
    Relationship Staff As Staff [ Cardinality = many, Inverse = Department ];

    /// Relationship to courses (one-to-many)
    Relationship Courses As Course [ Cardinality = many, Inverse = Department ];

    /// Calculate total budget including salaries
    Method CalculateBudget() As %Decimal
    {
        Set totalBudget = ..Budget
        // Add logic to calculate employee salaries
        Return totalBudget
    }

    /// Get total number of employees
    Method GetEmployeeCount() As %Integer
    {
        Set count = ..Students.Count() + ..Professors.Count() + ..Staff.Count()
        Return count
    }

    /// Index for DepartmentID
    Index DepartmentIDIndex On DepartmentID [ Unique ];

    /// Index for Name
    Index NameIndex On Name;
}
