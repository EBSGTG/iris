Class University.RESTClient Extends %RegisteredObject
{

/// Test REST service - Get all departments
ClassMethod TestGetAll() As %Status
{
        Write !, "Testing REST Service - Get All Departments", !
        Write "----------------------------------------", !
        
        Set httpRequest = ##class(%Net.HttpRequest).%New()
        Set httpRequest.Server = "localhost"
        Set httpRequest.Port = 52773
        Set httpRequest.Https = 0
        
        Set sc = httpRequest.Get("/csp/rest/department")
        
        If $$$ISOK(sc) {
                Write "Status: ", httpRequest.HttpResponse.StatusCode, !
                Write "Response: ", httpRequest.HttpResponse.Data.Read(), !
        } Else {
                Write "Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit sc
}

/// Test REST service - Get department by ID
ClassMethod TestGet(id As %String) As %Status
{
        Write !, "Testing REST Service - Get Department by ID: ", id, !
        Write "----------------------------------------", !
        
        Set httpRequest = ##class(%Net.HttpRequest).%New()
        Set httpRequest.Server = "localhost"
        Set httpRequest.Port = 52773
        Set httpRequest.Https = 0
        
        Set sc = httpRequest.Get("/csp/rest/department/" _ id)
        
        If $$$ISOK(sc) {
                Write "Status: ", httpRequest.HttpResponse.StatusCode, !
                Write "Response: ", httpRequest.HttpResponse.Data.Read(), !
        } Else {
                Write "Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit sc
}

/// Test REST service - Create department
ClassMethod TestCreate(name As %String, headID As %String = "", facultyID As %String = "") As %Status
{
        Write !, "Testing REST Service - Create Department", !
        Write "----------------------------------------", !
        
        Set httpRequest = ##class(%Net.HttpRequest).%New()
        Set httpRequest.Server = "localhost"
        Set httpRequest.Port = 52773
        Set httpRequest.Https = 0
        Set httpRequest.ContentType = "application/json"
        
        Set json = ##class(%DynamicObject).%New()
        Set json.Name = name
        If headID '= "" {
                Set json.HeadID = headID
        }
        If facultyID '= "" {
                Set json.FacultyID = facultyID
        }
        
        Set httpRequest.EntityBody = json.%ToJSON()
        
        Set sc = httpRequest.Post("/csp/rest/department")
        
        If $$$ISOK(sc) {
                Write "Status: ", httpRequest.HttpResponse.StatusCode, !
                Write "Response: ", httpRequest.HttpResponse.Data.Read(), !
        } Else {
                Write "Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit sc
}

/// Test REST service - Update department
ClassMethod TestUpdate(id As %String, name As %String, headID As %String = "", facultyID As %String = "") As %Status
{
        Write !, "Testing REST Service - Update Department: ", id, !
        Write "----------------------------------------", !
        
        Set httpRequest = ##class(%Net.HttpRequest).%New()
        Set httpRequest.Server = "localhost"
        Set httpRequest.Port = 52773
        Set httpRequest.Https = 0
        Set httpRequest.ContentType = "application/json"
        
        Set json = ##class(%DynamicObject).%New()
        Set json.Name = name
        If headID '= "" {
                Set json.HeadID = headID
        }
        If facultyID '= "" {
                Set json.FacultyID = facultyID
        }
        
        Set httpRequest.EntityBody = json.%ToJSON()
        
        Set sc = httpRequest.Put("/csp/rest/department/" _ id)
        
        If $$$ISOK(sc) {
                Write "Status: ", httpRequest.HttpResponse.StatusCode, !
                Write "Response: ", httpRequest.HttpResponse.Data.Read(), !
        } Else {
                Write "Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit sc
}

/// Test REST service - Delete department
ClassMethod TestDelete(id As %String) As %Status
{
        Write !, "Testing REST Service - Delete Department: ", id, !
        Write "----------------------------------------", !
        
        Set httpRequest = ##class(%Net.HttpRequest).%New()
        Set httpRequest.Server = "localhost"
        Set httpRequest.Port = 52773
        Set httpRequest.Https = 0
        
        Set sc = httpRequest.Delete("/csp/rest/department/" _ id)
        
        If $$$ISOK(sc) {
                Write "Status: ", httpRequest.HttpResponse.StatusCode, !
                Write "Response: ", httpRequest.HttpResponse.Data.Read(), !
        } Else {
                Write "Error: ", $System.Status.GetErrorText(sc), !
        }
        
        Quit sc
}

/// Run all REST tests
ClassMethod RunAllTests() As %Status
{
        Write !, "========================================", !
        Write "     REST SERVICE CLIENT TESTS", !
        Write "========================================", !
        
        Do ..TestGetAll()
        Write !
        
        Set deptId = $Order(^University.DepartmentD(""))
        If deptId '= "" {
                Do ..TestGet(deptId)
                Write !
        }
        
        Write "Note: Create, Update, Delete tests require valid data", !
        Write "Use: Do ##class(University.RESTClient).TestCreate(name, headID, facultyID)", !
        
        Quit $$$OK
}

}
