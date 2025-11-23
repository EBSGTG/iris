Class University.DepartmentSOAP Extends %SOAP.WebService
{

/// Name of the WebService.
Parameter SERVICENAME = "DepartmentService";

/// SOAP Namespace for the WebService
Parameter NAMESPACE = "http://tempuri.org";

/// Namespaces of referenced classes will be used in the WSDL.
Parameter USECLASSNAMESPACES = 1;

/// Get all departments
Method GetAllDepartments() As %ListOfObjects(ELEMENTTYPE="University.DepartmentInfo") [ WebMethod ]
{
        Set list = ##class(%ListOfObjects).%New()
        
        // Use SQL query which is namespace-aware
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare("SELECT %ID, Name, Head, Faculty FROM University.Department ORDER BY Name")
        
        If $$$ISOK(sc) {
                Set result = statement.%Execute()
                While result.%Next() {
                        Set deptId = result.%Get("ID")
                        Set dept = ##class(University.Department).%OpenId(deptId)
                        If $IsObject(dept) {
                                Set info = ##class(University.DepartmentInfo).%New()
                                Set info.ID = dept.%Id()
                                Set info.Name = dept.Name
                                If $IsObject(dept.Head) {
                                        Set info.HeadID = dept.Head.%Id()
                                        Set info.HeadName = dept.Head.Name
                                }
                                If $IsObject(dept.Faculty) {
                                        Set info.FacultyID = dept.Faculty.%Id()
                                        Set info.FacultyName = dept.Faculty.Name
                                }
                                Do list.Insert(info)
                        }
                }
        }
        
        Quit list
}

/// Get department by ID
Method GetDepartment(id As %String) As University.DepartmentInfo [ WebMethod ]
{
        Set dept = ##class(University.Department).%OpenId(id)
        If '$IsObject(dept) {
                Quit $$$NULLOREF
        }
        
        Set info = ##class(University.DepartmentInfo).%New()
        Set info.ID = dept.%Id()
        Set info.Name = dept.Name
        If $IsObject(dept.Head) {
                Set info.HeadID = dept.Head.%Id()
                Set info.HeadName = dept.Head.Name
        }
        If $IsObject(dept.Faculty) {
                Set info.FacultyID = dept.Faculty.%Id()
                Set info.FacultyName = dept.Faculty.Name
        }
        
        Quit info
}

/// Create new department
Method CreateDepartment(name As %String, headID As %String, facultyID As %String) As %String [ WebMethod ]
{
        Set dept = ##class(University.Department).%New()
        Set dept.Name = name
        
        If headID '= "" {
                Set dept.Head = ##class(University.Professor).%OpenId(headID)
        }
        
        If facultyID '= "" {
                Set dept.Faculty = ##class(University.Faculty).%OpenId(facultyID)
        }
        
        Set sc = dept.%Save()
        
        If $$$ISERR(sc) {
                Quit "Error: " _ $System.Status.GetErrorText(sc)
        }
        
        Quit "Department created with ID: " _ dept.%Id()
}

/// Update department
Method UpdateDepartment(id As %String, name As %String, headID As %String, facultyID As %String) As %String [ WebMethod ]
{
        Set dept = ##class(University.Department).%OpenId(id)
        If '$IsObject(dept) {
                Quit "Error: Department not found"
        }
        
        If name '= "" {
                Set dept.Name = name
        }
        
        If headID '= "" {
                Set dept.Head = ##class(University.Professor).%OpenId(headID)
        }
        
        If facultyID '= "" {
                Set dept.Faculty = ##class(University.Faculty).%OpenId(facultyID)
        }
        
        Set sc = dept.%Save()
        
        If $$$ISERR(sc) {
                Quit "Error: " _ $System.Status.GetErrorText(sc)
        }
        
        Quit "Department updated successfully"
}

/// Delete department
Method DeleteDepartment(id As %String) As %String [ WebMethod ]
{
        Set sc = ##class(University.Department).%DeleteId(id)
        
        If $$$ISERR(sc) {
                Quit "Error: " _ $System.Status.GetErrorText(sc)
        }
        
        Quit "Department deleted successfully"
}

}
