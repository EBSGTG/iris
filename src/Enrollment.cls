/// Enrollment class representing student course enrollments
Class Enrollment Extends %Persistent
{
    /// Enrollment ID
    Property EnrollmentID As %String [ Required ];

    /// Semester when enrolled
    Property Semester As %String;

    /// Grade received (A, B, C, D, F)
    Property Grade As %String;

    /// Date of enrollment
    Property EnrollmentDate As %Date;

    /// Enrollment status (Active, Completed, Withdrawn)
    Property Status As %String;

    /// Reference to student (many-to-one relationship)
    Property Student As Student;

    /// Reference to course (many-to-one relationship)
    Property Course As Course;

    /// Calculate GPA points for this enrollment
    Method CalculateGPAPoints() As %Float
    {
        If ..Grade = "" Return 0
        Set gradePoints = ..Student.GetGradePoints(..Grade)
        Return gradePoints * ..Course.Credits
    }

    /// Check if the student passed the course
    Method IsPassed() As %Boolean
    {
        Set grade = $ZConvert(..Grade, "U")
        If (grade = "A") || (grade = "B") || (grade = "C") || (grade = "D") {
            Return 1
        } Else {
            Return 0
        }
    }

    /// Get enrollment summary
    Method GetEnrollmentSummary() As %String
    {
        Return ..Student.Name _ " enrolled in " _ ..Course.Title _ " (" _ ..Semester _ ") - Grade: " _ ..Grade
    }

    /// Index for EnrollmentID
    Index EnrollmentIDIndex On EnrollmentID [ Unique ];

    /// Index for Student
    Index StudentIndex On Student;

    /// Index for Course
    Index CourseIndex On Course;

    /// Index for Semester
    Index SemesterIndex On Semester;
}
