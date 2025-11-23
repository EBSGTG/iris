Class University.SOAPClient Extends %RegisteredObject
{

/// Test SOAP service - Get all departments
ClassMethod TestGetAll() As %Status
{
        Write !, "Testing SOAP Service - Get All Departments", !
        Write "----------------------------------------", !
        
        Try {
                Set client = ##class(University.DepartmentSOAP).%New()
                Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
                
                Set list = client.GetAllDepartments()
                
                Write "Total departments: ", list.Count(), !
                For i = 1:1:list.Count() {
                        Set dept = list.GetAt(i)
                        Write "  ", dept.Name, " (ID: ", dept.ID, ")", !
                }
        } Catch ex {
                Write "Error: ", ex.Name, !
                If $IsObject(ex) {
                        Write "  Details: ", $System.Status.GetErrorText(ex.AsStatus()), !
                }
        }
        
        Quit $$$OK
}

/// Test SOAP service - Get department by ID
ClassMethod TestGet(id As %String) As %Status
{
        Write !, "Testing SOAP Service - Get Department by ID: ", id, !
        Write "----------------------------------------", !
        
        Try {
                Set client = ##class(University.DepartmentSOAP).%New()
                Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
                
                Set dept = client.GetDepartment(id)
                
                If $IsObject(dept) {
                        Write "Department: ", dept.Name, !
                        Write "ID: ", dept.ID, !
                        Write "Head: ", dept.HeadName, !
                        Write "Faculty: ", dept.FacultyName, !
                } Else {
                        Write "Department not found", !
                }
        } Catch ex {
                Write "Error: ", ex.Name, !
                If $IsObject(ex) {
                        Write "  Details: ", $System.Status.GetErrorText(ex.AsStatus()), !
                }
        }
        
        Quit $$$OK
}

/// Test SOAP service - Create department
ClassMethod TestCreate(name As %String, headID As %String = "", facultyID As %String = "") As %Status
{
        Write !, "Testing SOAP Service - Create Department", !
        Write "----------------------------------------", !
        
        Try {
                Set client = ##class(University.DepartmentSOAP).%New()
                Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
                
                Set result = client.CreateDepartment(name, headID, facultyID)
                Write result, !
        } Catch ex {
                Write "Error: ", ex.Name, !
                If $IsObject(ex) {
                        Write "  Details: ", $System.Status.GetErrorText(ex.AsStatus()), !
                }
        }
        
        Quit $$$OK
}

/// Test SOAP service - Update department
ClassMethod TestUpdate(id As %String, name As %String, headID As %String = "", facultyID As %String = "") As %Status
{
        Write !, "Testing SOAP Service - Update Department: ", id, !
        Write "----------------------------------------", !
        
        Try {
                Set client = ##class(University.DepartmentSOAP).%New()
                Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
                
                Set result = client.UpdateDepartment(id, name, headID, facultyID)
                Write result, !
        } Catch ex {
                Write "Error: ", ex.Name, !
                If $IsObject(ex) {
                        Write "  Details: ", $System.Status.GetErrorText(ex.AsStatus()), !
                }
        }
        
        Quit $$$OK
}

/// Test SOAP service - Delete department
ClassMethod TestDelete(id As %String) As %Status
{
        Write !, "Testing SOAP Service - Delete Department: ", id, !
        Write "----------------------------------------", !
        
        Try {
                Set client = ##class(University.DepartmentSOAP).%New()
                Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
                
                Set result = client.DeleteDepartment(id)
                Write result, !
        } Catch ex {
                Write "Error: ", ex.Name, !
                If $IsObject(ex) {
                        Write "  Details: ", $System.Status.GetErrorText(ex.AsStatus()), !
                }
        }
        
        Quit $$$OK
}

/// Run all SOAP tests
ClassMethod RunAllTests() As %Status
{
        Write !, "========================================", !
        Write "     SOAP SERVICE CLIENT TESTS", !
        Write "========================================", !
        
        Do ..TestGetAll()
        Write !
        
        // Use SQL to get first department ID
        Set statement = ##class(%SQL.Statement).%New()
        Set sc = statement.%Prepare("SELECT TOP 1 %ID FROM University.Department")
        If $$$ISOK(sc) {
                Set result = statement.%Execute()
                If result.%Next() {
                        Set deptId = result.%Get("ID")
                        Do ..TestGet(deptId)
                        Write !
                }
        }
        
        Write "Note: Create, Update, Delete tests require valid data", !
        Write "Use: Do ##class(University.SOAPClient).TestCreate(name, headID, facultyID)", !
        
        Quit $$$OK
}

}
