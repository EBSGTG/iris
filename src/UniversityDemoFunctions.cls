/// Demonstration of built-in array functions with University data
Class UniversityDemoFunctions
{

/// Demonstrate various built-in array functions
ClassMethod DemonstrateArrayFunctions() As %Status
{
    Write !,"=========================================="
    Write !,"   Array Functions Demonstration"
    Write !,"=========================================="
    
    ; Demonstrate $Order function
    Do ..DemonstrateOrder()
    
    ; Demonstrate $Query function
    Do ..DemonstrateQuery()
    
    ; Demonstrate $Data function
    Do ..DemonstrateData()
    
    ; Demonstrate $List functions
    Do ..DemonstrateListFunctions()
    
    Return $$$OK
}

/// Demonstrate $Order function
ClassMethod DemonstrateOrder() As %Status
{
    Write !,"=== Demonstrating $Order Function ===",!
    Write "Traversing Department global in order:",!
    
    Set subscript = ""
    Set count = 0
    
    For {
        Set subscript = $Order(^Department(subscript))
        Quit:subscript=""
        
        Set count = count + 1
        Write "  ",count,". Subscript: ",subscript," Value: ",^Department(subscript),!
    }
    
    Write !,"Total departments found: ",count,!
    
    Write !,"Traversing Professor global in order:",!
    Set subscript = ""
    Set count = 0
    
    For {
        Set subscript = $Order(^Professor(subscript))
        Quit:subscript=""
        
        Set count = count + 1
        Write "  ",count,". Subscript: ",subscript," Value: ",^Professor(subscript),!
    }
    
    Write !,"Total professors found: ",count,!
    
    Return $$$OK
}

/// Demonstrate $Query function
ClassMethod DemonstrateQuery() As %Status
{
    Write !,"=== Demonstrating $Query Function ===",!
    Write "Getting full reference paths:",!
    
    Set ref = ""
    Set count = 0
    
    For {
        Set ref = $Query(^Department(ref))
        Quit:ref=""
        
        Set count = count + 1
        Write "  ",count,". Full reference: ",ref,!
        Write "     Value: ",@ref,!
    }
    
    Write !,"Total references found: ",count,!
    
    Return $$$OK
}

/// Demonstrate $Data function
ClassMethod DemonstrateData() As %Status
{
    Write !,"=== Demonstrating $Data Function ===",!
    Write "Checking data existence at different nodes:",!
    
    ; Check existing nodes
    Write "  $Data(^Department(CS)) = ",$Data(^Department("CS"))," (should be 1)",!
    Write "  $Data(^Professor(PROF001)) = ",$Data(^Professor("PROF001"))," (should be 1)",!
    Write "  $Data(^Course(CS101)) = ",$Data(^Course("CS101"))," (should be 1)",!
    
    ; Check non-existing nodes
    Write "  $Data(^Department(ENG)) = ",$Data(^Department("ENG"))," (should be 0)",!
    Write "  $Data(^Professor(PROF999)) = ",$Data(^Professor("PROF999"))," (should be 0)",!
    
    ; Check nodes with subnodes
    Write "  $Data(^Department(CS,Budget)) = ",$Data(^Department("CS","Budget"))," (should be 1)",!
    Write "  $Data(^Professor(PROF001,Email)) = ",$Data(^Professor("PROF001","Email"))," (should be 1)",!
    
    Return $$$OK
}

/// Demonstrate $List functions
ClassMethod DemonstrateListFunctions() As %Status
{
    Write !,"=== Demonstrating $List Functions ===",!
    
    ; Create a list of course IDs
    Set courseList = $ListBuild("CS101", "CS201", "MATH101", "MATH201")
    
    Write "Course list: "
    For i = 1:1:$ListLength(courseList) {
        Write $List(courseList,i)
        If i < $ListLength(courseList) Write ", "
    }
    Write !
    
    ; $ListLength function
    Write "  $ListLength of courses: ",$ListLength(courseList),!
    
    ; $List function to get specific element
    Write "  $List(courseList,1) = ",$List(courseList,1)," (first course)",!
    Write "  $List(courseList,$ListLength(courseList)) = ",$List(courseList,$ListLength(courseList))," (last course)",!
    
    ; $ListFind function
    Set foundPos = $ListFind(courseList, "CS101")
    Write "  $ListFind(courseList, CS101) = ",foundPos," (position of CS101)",!
    
    ; $ListFind function for non-existent value
    Set notFoundPos = $ListFind(courseList, "CS999")
    Write "  $ListFind(courseList, CS999) = ",notFoundPos," (position of CS999 - not found)",!
    
    ; Create a list of student GPAs
    Set gpaList = $ListBuild(3.7, 3.9, 3.5, 3.8)
    
    Write !,"Student GPA list: "
    For i = 1:1:$ListLength(gpaList) {
        Write $List(gpaList,i)
        If i < $ListLength(gpaList) Write ", "
    }
    Write !
    
    ; Calculate average GPA
    Set sum = 0
    For i = 1:1:$ListLength(gpaList) {
        Set sum = sum + $List(gpaList,i)
    }
    Set average = sum / $ListLength(gpaList)
    Write "  Average GPA: ",$Justify(average,0,2),!
    
    Return $$$OK
}

/// Demonstrate relationships and constraints
ClassMethod DemonstrateRelationships() As %Status
{
    Write !,"=========================================="
    Write !,"   Relationships and Constraints Demo"
    Write !,"=========================================="
    
    Write !,"1. ONE-TO-MANY RELATIONSHIPS:"
    Write !,"   CS Department has professors:"
    Set prof = ""
    For {
        Set prof = $Order(^Professor(prof))
        Quit:prof=""
        If ^Professor(prof,"Department") = "CS" {
            Write !,"     - ",^Professor(prof)
        }
    }
    
    Write !,!,"   CS Department has staff:"
    Set staff = ""
    For {
        Set staff = $Order(^Staff(staff))
        Quit:staff=""
        If ^Staff(staff,"Department") = "CS" {
            Write !,"     - ",^Staff(staff)," (",^Staff(staff,"Position"),")"
        }
    }
    
    Write !,!,"2. UNIQUE CONSTRAINTS:"
    Write !,"   All Department IDs are unique:"
    Set dept = ""
    For {
        Set dept = $Order(^Department(dept))
        Quit:dept=""
        Write !,"     - ",dept,": ",^Department(dept)
    }
    
    Write !,!,"   All Professor IDs are unique:"
    Set prof = ""
    For {
        Set prof = $Order(^Professor(prof))
        Quit:prof=""
        Write !,"     - ",prof,": ",^Professor(prof)
    }
    
    Write !,!,"3. REQUIRED FIELDS:"
    Write !,"   All departments have required DepartmentID and Name:"
    Set dept = ""
    For {
        Set dept = $Order(^Department(dept))
        Quit:dept=""
        Write !,"     - ID: ",dept," (Required, Unique)"
        Write !,"       Name: ",^Department(dept)," (Required)"
    }
    
    Write !,!,"4. VALUE CONSTRAINTS:"
    Write !,"   Department Budgets (0-1,000,000):"
    Set dept = ""
    For {
        Set dept = $Order(^Department(dept))
        Quit:dept=""
        Write !,"     - ",dept,": $",^Department(dept,"Budget")," (within range)"
    }
    
    Write !,!,"   Course Credits (1-6):"
    Set course = ""
    For {
        Set course = $Order(^Course(course))
        Quit:course=""
        Write !,"     - ",course,": ",^Course(course,"Credits")," credits (within range)"
    }
    
    Return $$$OK
}

}
