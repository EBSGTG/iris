/// Professor class extending Person
Class Professor Extends Person
{
    /// Professor ID
    Property ProfessorID As %String [ Required ];

    /// Professor's salary
    Property Salary As %Decimal;

    /// Professor's specialization area
    Property Specialization As %String;

    /// Reference to department (many-to-one relationship)
    Property Department As Department;

    /// Relationship to courses taught (one-to-many)
    Relationship Courses As Course [ Cardinality = many, Inverse = Professor ];

    /// Teach a course
    Method Teach(course As Course) As %Boolean
    {
        Set course.Professor = $This
        Set sc = course.%Save()
        If $$$ISOK(sc) {
            Return 1
        } Else {
            Return 0
        }
    }

    /// Get total number of courses taught
    Method GetCourseCount() As %Integer
    {
        Return ..Courses.Count()
    }

    /// Override GetFullName to include Professor title
    Method GetFullName() As %String
    {
        Return "Prof. " _ ..Name _ " (ID: " _ ..ProfessorID _ ")"
    }

    /// Index for ProfessorID
    Index ProfessorIDIndex On ProfessorID [ Unique ];

    /// Index for Department
    Index DepartmentIndex On Department;
}
