/// Course class representing university courses
Class Course Extends %Persistent
{
    /// Course ID - required and unique
    Property CourseID As %String [ Required, Unique ];

    /// Course title with length constraints
    Property Title As %String(MINLEN = 5, MAXLEN = 100) [ Required ];

    /// Number of credits with value constraints
    Property Credits As %Integer(MINVAL = 1, MAXVAL = 6);

    /// Course description
    Property Description As %String;

    /// Course syllabus as character stream
    Property Syllabus As %Stream.GlobalCharacter;

    /// Prerequisites as list of strings
    Property Prerequisites As %List;

    /// Course tags as array of strings
    Property Tags As array Of %String;

    /// Reference to department (many-to-one relationship)
    Property Department As Department;

    /// Reference to professor teaching the course
    Property Professor As Professor;

    /// Relationship to enrollments (one-to-many)
    Relationship Enrollments As Enrollment [ Cardinality = many, Inverse = Course ];

    /// Add a prerequisite course
    Method AddPrerequisite(prereqCourseID As %String) As %Boolean
    {
        If ..Prerequisites = "" {
            Set ..Prerequisites = $ListBuild(prereqCourseID)
        } Else {
            Set ..Prerequisites = ..Prerequisites _ $ListBuild(prereqCourseID)
        }
        Set sc = ..%Save()
        If $$$ISOK(sc) {
            Return 1
        } Else {
            Return 0
        }
    }

    /// Get number of enrolled students
    Method GetEnrollmentCount() As %Integer
    {
        Return ..Enrollments.Count()
    }

    /// Add a tag to the course
    Method AddTag(tag As %String) As %Boolean
    {
        Set key = ..Tags.Next()
        Set ..Tags(key) = tag
        Set sc = ..%Save()
        If $$$ISOK(sc) {
            Return 1
        } Else {
            Return 0
        }
    }

    /// Get all prerequisites as a formatted string
    Method GetPrerequisitesString() As %String
    {
        Set result = ""
        For i = 1:1:$ListLength(..Prerequisites) {
            If result '= "" Set result = result _ ", "
            Set result = result _ $List(..Prerequisites, i)
        }
        Return result
    }

    /// Index for CourseID
    Index CourseIDIndex On CourseID [ Unique ];

    /// Index for Department
    Index DepartmentIndex On Department;

    /// Index for Professor
    Index ProfessorIndex On Professor;
}
