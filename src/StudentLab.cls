/// Student Lab Class for IRIS Global Operations
/// This class demonstrates working with globals containing different data types
/// and various built-in array functions
Class StudentLab
{

/// Global name for storing student data
Parameter GLOBALNAME = "^StudentData";

/// Initialize the global with sample data
ClassMethod InitializeGlobal()
{
    // Clear existing data
    Kill @..#GLOBALNAME
    
    // Subscript 1: Number (Student ID)
    Set ^StudentData(1001) = "John Smith"
    Set ^StudentData(1002) = "Jane Doe"
    Set ^StudentData(1003) = "Bob Johnson"
    
    // Subscript 2: Date (Enrollment Date)
    Set ^StudentData("2024-01-15") = "Spring 2024 Semester"
    Set ^StudentData("2024-06-01") = "Summer 2024 Semester"
    Set ^StudentData("2024-09-01") = "Fall 2024 Semester"
    
    // Subscript 3: String (Course Code)
    Set ^StudentData("CS101") = "Introduction to Programming"
    Set ^StudentData("MATH201") = "Calculus I"
    Set ^StudentData("ENG102") = "Technical Writing"
    
    // Subscript 4: List (Array of grades)
    Set ^StudentData("GRADES",1) = 95
    Set ^StudentData("GRADES",2) = 87
    Set ^StudentData("GRADES",3) = 92
    Set ^StudentData("GRADES",4) = 78
    Set ^StudentData("GRADES",5) = 88
    
    Write !,"Global initialized with sample data",!
}

/// Read input parameters from device
ClassMethod ReadInputParameters() As %Status
{
    Write !,"=== Student Lab Input Parameters ===",!
    
    // Read student information
    Read !,"Enter student ID (number): ", studentId
    Read !,"Enter enrollment date (YYYY-MM-DD): ", enrollmentDate
    Read !,"Enter course code (string): ", courseCode
    Read !,"Enter number of grades to input: ", numGrades
    
    // Validate and convert input
    If '$IsValidNum(studentId) {
        Write !,"Error: Invalid student ID"
        Return $$$ERROR($$$GeneralError, "Invalid student ID")
    }
    
    If '$IsValidNum(numGrades) || (numGrades < 1) {
        Write !,"Error: Invalid number of grades"
        Return $$$ERROR($$$GeneralError, "Invalid number of grades")
    }
    
    // Read grades
    Set gradeList = ""
    For i = 1:1:numGrades {
        Read !,"Enter grade ",i,": ", grade
        If '$IsValidNum(grade) {
            Write !,"Error: Invalid grade"
            Return $$$ERROR($$$GeneralError, "Invalid grade")
        }
        Set gradeList = gradeList_$ListBuild(grade)
    }
    
    // Store input data in global
    Set ^StudentData(studentId) = "Student from input"
    Set ^StudentData(enrollmentDate) = "Enrollment from input"
    Set ^StudentData(courseCode) = "Course from input"
    
    // Store grades as list
    For i = 1:1:$ListLength(gradeList) {
        Set ^StudentData("INPUTGRADES",i) = $List(gradeList,i)
    }
    
    Write !,"Input parameters stored successfully!",!
    Return $$$OK
}

/// Demonstrate $Order function - traversing global in order
ClassMethod DemonstrateOrder() As %Status
{
    Write !,"=== Demonstrating $Order Function ===",!
    Write "Traversing global in order:",!
    
    Set subscript = ""
    Set count = 0
    
    For {
        Set subscript = $Order(^StudentData(subscript))
        Quit:subscript=""
        
        Set count = count + 1
        If $Data(^StudentData(subscript)) = 1 {
            Write "  ",count,". Subscript: ",subscript," Value: ",^StudentData(subscript),!
        } Else {
            Write "  ",count,". Subscript: ",subscript," (has subnodes)",!
        }
    }
    
    Write !,"Total entries found: ",count,!
    Return $$$OK
}

/// Demonstrate $Query function - getting full reference path
ClassMethod DemonstrateQuery() As %Status
{
    Write !,"=== Demonstrating $Query Function ===",!
    Write "Getting full reference paths:",!
    
    Set ref = ""
    Set count = 0
    Set maxCount = 50  ; Safety limit to prevent infinite loops
    
    For {
        Set ref = $Query(^StudentData(ref))
        Quit:ref=""
        Quit:count>=maxCount  ; Safety check
        
        Set count = count + 1
        Write "  ",count,". Full reference: ",ref,!
        Write "     Value: ",@ref,!
    }
    
    If count >= maxCount {
        Write !,"(Stopped at ",maxCount," references for safety)",!
    }
    
    Write !,"Total references found: ",count,!
    Return $$$OK
}

/// Demonstrate $Data function - checking data existence
ClassMethod DemonstrateData() As %Status
{
    Write !,"=== Demonstrating $Data Function ===",!
    Write "Checking data existence at different nodes:",!
    
    // Check existing nodes
    Write "  $Data(^StudentData(1001)) = ",$Data(^StudentData(1001))," (should be 1)",!
    Write "  $Data(^StudentData(CS101)) = ",$Data(^StudentData("CS101"))," (should be 1)",!
    Write "  $Data(^StudentData(GRADES)) = ",$Data(^StudentData("GRADES"))," (should be 10)",!
    
    // Check non-existing nodes
    Write "  $Data(^StudentData(9999)) = ",$Data(^StudentData(9999))," (should be 0)",!
    Write "  $Data(^StudentData(NONEXISTENT)) = ",$Data(^StudentData("NONEXISTENT"))," (should be 0)",!
    
    Return $$$OK
}

/// Demonstrate $List functions - working with lists
ClassMethod DemonstrateListFunctions() As %Status
{
    Write !,"=== Demonstrating $List Functions ===",!
    
    // Get the grades list
    Set gradeList = ""
    Set i = 1
    While $Data(^StudentData("GRADES",i)) {
        Set gradeList = gradeList_$ListBuild(^StudentData("GRADES",i))
        Set i = i + 1
    }
    
    Write "Original grades list: "
    For i = 1:1:$ListLength(gradeList) {
        Write $List(gradeList,i)
        If i < $ListLength(gradeList) Write ","
    }
    Write !
    
    // $ListLength function
    Write "  $ListLength of grades: ",$ListLength(gradeList),!
    
    // $List function to get specific element
    Write "  $List(gradeList,1) = ",$List(gradeList,1)," (first grade)",!
    Write "  $List(gradeList,$ListLength(gradeList)) = ",$List(gradeList,$ListLength(gradeList))," (last grade)",!
    
    // Calculate average grade
    Set sum = 0
    For i = 1:1:$ListLength(gradeList) {
        Set sum = sum + $List(gradeList,i)
    }
    Set average = sum / $ListLength(gradeList)
    Write "  Average grade: ",$Justify(average,0,2),!
    
    // $ListFind function
    Set foundPos = $ListFind(gradeList, 95)
    Write "  $ListFind(gradeList, 95) = ",foundPos," (position of grade 95)",!
    
    // $ListFind function for non-existent value
    Set notFoundPos = $ListFind(gradeList, 100)
    Write "  $ListFind(gradeList, 100) = ",notFoundPos," (position of grade 100 - not found)",!
    
    Return $$$OK
}

/// Main method to run the complete lab demonstration
ClassMethod RunLab() As %Status
{
    Write !,"=========================================="
    Write !,"     IRIS Student Lab Demonstration"
    Write !,"=========================================="
    
    // Initialize global
    Do ..InitializeGlobal()
    
    // Read input parameters
    Set sc = ..ReadInputParameters()
    If $$$ISERR(sc) Return sc
    
    // Demonstrate all functions
    Do ..DemonstrateOrder()
    Do ..DemonstrateQuery()
    Do ..DemonstrateData()
    Do ..DemonstrateListFunctions()
    
    Write !,"=========================================="
    Write !,"     Lab demonstration completed!"
    Write !,"=========================================="
    
    Return $$$OK
}

/// Utility method to display global contents
ClassMethod DisplayGlobal()
{
    Write !,"=== Current Global Contents ===",!
    
    Set ref = ""
    Set count = 0
    
    For {
        Set ref = $Query(^StudentData(ref))
        Quit:ref=""
        
        Set count = count + 1
        Write count,". ",ref," = ",@ref,!
    }
    
    Write !,"Total entries: ",count,!
}

}
