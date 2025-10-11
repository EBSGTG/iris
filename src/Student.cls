/// Student class extending Person
Class Student Extends Person
{
    /// Student ID
    Property StudentID As %String [ Required ];

    /// Student's GPA
    Property GPA As %Float;

    /// Number of credits earned
    Property Credits As %Integer;

    /// Student photo as binary stream
    Property Photo As %Stream.GlobalBinary;

    /// Student biography as character stream
    Property Bio As %Stream.GlobalCharacter;

    /// Reference to department (many-to-one relationship)
    Property Department As Department;

    /// Relationship to enrollments (one-to-many)
    Relationship Enrollments As Enrollment [ Cardinality = many, Inverse = Student ];

    /// Enroll in a course
    Method Enroll(course As Course, semester As %String) As %Boolean
    {
        Set enrollment = ##class(Enrollment).%New()
        Set enrollment.Student = $This
        Set enrollment.Course = course
        Set enrollment.Semester = semester
        Set enrollment.EnrollmentDate = +$Horolog
        Set enrollment.Status = "Active"
        
        Set sc = enrollment.%Save()
        If $$$ISOK(sc) {
            Return 1
        } Else {
            Return 0
        }
    }

    /// Calculate current GPA
    Method CalculateGPA() As %Float
    {
        Set totalPoints = 0
        Set totalCredits = 0
        
        Set rs = ..Enrollments.Execute()
        While rs.%Next() {
            Set enrollment = rs.GetObject()
            If enrollment.Grade '= "" {
                Set gradePoints = ..GetGradePoints(enrollment.Grade)
                Set totalPoints = totalPoints + (gradePoints * enrollment.Course.Credits)
                Set totalCredits = totalCredits + enrollment.Course.Credits
            }
        }
        
        If totalCredits > 0 {
            Return totalPoints / totalCredits
        } Else {
            Return 0
        }
    }

    /// Convert letter grade to points
    Method GetGradePoints(grade As %String) As %Float
    {
        Set grade = $ZConvert(grade, "U")
        If grade = "A" Return 4.0
        If grade = "B" Return 3.0
        If grade = "C" Return 2.0
        If grade = "D" Return 1.0
        If grade = "F" Return 0.0
        Return 0.0
    }

    /// Override GetFullName to include Student ID
    Method GetFullName() As %String
    {
        Return ..Name _ " (ID: " _ ..StudentID _ ")"
    }

    /// Index for StudentID
    Index StudentIDIndex On StudentID [ Unique ];

    /// Index for Department
    Index DepartmentIndex On Department;
}
