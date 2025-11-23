Class University.DepartmentREST Extends %CSP.REST
{

Parameter CHARSET = "utf-8";

Parameter CONTENTTYPE = "application/json";

Parameter HandleCorsRequest = 1;

XData UrlMap [ XMLNamespace = "http://www.intersystems.com/urlmap" ]
{
<Routes>
    <Route Url="/department" Method="GET" Call="GetAll"/>
    <Route Url="/department/:id" Method="GET" Call="GetById"/>
    <Route Url="/department" Method="POST" Call="Create"/>
    <Route Url="/department/:id" Method="PUT" Call="Update"/>
    <Route Url="/department/:id" Method="DELETE" Call="Delete"/>
</Routes>
}

/// Get all departments
ClassMethod GetAll() As %Status
{
        Set %response.ContentType = "application/json"
        
        Set tSC = $$$OK
        Set departments = ##class(%DynamicArray).%New()
        
        Try {
                // Use SQL query which is namespace-aware
                Set statement = ##class(%SQL.Statement).%New()
                Set sc = statement.%Prepare("SELECT %ID, Name, Head, Faculty FROM University.Department")
                
                If $$$ISOK(sc) {
                        Set result = statement.%Execute()
                        While result.%Next() {
                                Set deptId = result.%Get("ID")
                                Set dept = ##class(University.Department).%OpenId(deptId)
                                If $IsObject(dept) {
                                        Set deptObj = ##class(%DynamicObject).%New()
                                        Set deptObj.ID = dept.%Id()
                                        Set deptObj.Name = dept.Name
                                        If $IsObject(dept.Head) {
                                                Set deptObj.HeadID = dept.Head.%Id()
                                                Set deptObj.HeadName = dept.Head.Name
                                        }
                                        If $IsObject(dept.Faculty) {
                                                Set deptObj.FacultyID = dept.Faculty.%Id()
                                                Set deptObj.FacultyName = dept.Faculty.Name
                                        }
                                        Do departments.%Push(deptObj)
                                }
                        }
                }
                
                Write departments.%ToJSON()
        } Catch ex {
                Set %response.Status = "500 Internal Server Error"
                Set error = ##class(%DynamicObject).%New()
                Set error.error = ex.Name _ ": " _ $Get(ex.Data, "Unknown error")
                Write error.%ToJSON()
        }
        
        Quit tSC
}

/// Get department by ID
ClassMethod GetById(id As %String) As %Status
{
        Set %response.ContentType = "application/json"
        
        Try {
                Set dept = ##class(University.Department).%OpenId(id)
                If '$IsObject(dept) {
                        Set %response.Status = "404 Not Found"
                        Set error = ##class(%DynamicObject).%New()
                        Set error.error = "Department not found"
                        Write error.%ToJSON()
                        Quit
                }
                
                Set deptObj = ##class(%DynamicObject).%New()
                Set deptObj.ID = dept.%Id()
                Set deptObj.Name = dept.Name
                If $IsObject(dept.Head) {
                        Set deptObj.HeadID = dept.Head.%Id()
                        Set deptObj.HeadName = dept.Head.Name
                }
                If $IsObject(dept.Faculty) {
                        Set deptObj.FacultyID = dept.Faculty.%Id()
                        Set deptObj.FacultyName = dept.Faculty.Name
                }
                
                Write deptObj.%ToJSON()
        } Catch ex {
                Set %response.Status = "500 Internal Server Error"
                Set error = ##class(%DynamicObject).%New()
                Set error.error = ex.Name _ ": " _ $Get(ex.Data, "Unknown error")
                Write error.%ToJSON()
        }
        
        Quit $$$OK
}

/// Create new department
ClassMethod Create() As %Status
{
        Set %response.ContentType = "application/json"
        
        Try {
                // Read JSON from request
                Set stream = %request.Content
                Set json = ""
                While 'stream.AtEnd {
                        Set json = json _ stream.Read()
                }
                
                // Parse JSON
                Set data = ##class(%DynamicObject).%FromJSON(json)
                
                // Create department
                Set dept = ##class(University.Department).%New()
                Set dept.Name = data.Name
                
                If data.HeadID '= "" {
                        Set dept.Head = ##class(University.Professor).%OpenId(data.HeadID)
                }
                
                If data.FacultyID '= "" {
                        Set dept.Faculty = ##class(University.Faculty).%OpenId(data.FacultyID)
                }
                
                Set sc = dept.%Save()
                
                If $$$ISERR(sc) {
                        Set %response.Status = "400 Bad Request"
                        Set error = ##class(%DynamicObject).%New()
                        Set error.error = $System.Status.GetErrorText(sc)
                        Write error.%ToJSON()
                } Else {
                        Set %response.Status = "201 Created"
                        Set result = ##class(%DynamicObject).%New()
                        Set result.id = dept.%Id()
                        Set result.message = "Department created successfully"
                        Write result.%ToJSON()
                }
        } Catch ex {
                Set %response.Status = "500 Internal Server Error"
                Set error = ##class(%DynamicObject).%New()
                Set error.error = ex.Name _ ": " _ $Get(ex.Data, "Unknown error")
                Write error.%ToJSON()
        }
        
        Quit $$$OK
}

/// Update department
ClassMethod Update(id As %String) As %Status
{
        Set %response.ContentType = "application/json"
        
        Try {
                Set dept = ##class(University.Department).%OpenId(id)
                If '$IsObject(dept) {
                        Set %response.Status = "404 Not Found"
                        Set error = ##class(%DynamicObject).%New()
                        Set error.error = "Department not found"
                        Write error.%ToJSON()
                        Quit
                }
                
                // Read JSON from request
                Set stream = %request.Content
                Set json = ""
                While 'stream.AtEnd {
                        Set json = json _ stream.Read()
                }
                
                // Parse JSON
                Set data = ##class(%DynamicObject).%FromJSON(json)
                
                // Update properties
                If data.Name '= "" {
                        Set dept.Name = data.Name
                }
                
                If data.HeadID '= "" {
                        Set dept.Head = ##class(University.Professor).%OpenId(data.HeadID)
                }
                
                If data.FacultyID '= "" {
                        Set dept.Faculty = ##class(University.Faculty).%OpenId(data.FacultyID)
                }
                
                Set sc = dept.%Save()
                
                If $$$ISERR(sc) {
                        Set %response.Status = "400 Bad Request"
                        Set error = ##class(%DynamicObject).%New()
                        Set error.error = $System.Status.GetErrorText(sc)
                        Write error.%ToJSON()
                } Else {
                        Set result = ##class(%DynamicObject).%New()
                        Set result.id = dept.%Id()
                        Set result.message = "Department updated successfully"
                        Write result.%ToJSON()
                }
        } Catch ex {
                Set %response.Status = "500 Internal Server Error"
                Set error = ##class(%DynamicObject).%New()
                Set error.error = ex.Name _ ": " _ $Get(ex.Data, "Unknown error")
                Write error.%ToJSON()
        }
        
        Quit $$$OK
}

/// Delete department
ClassMethod Delete(id As %String) As %Status
{
        Set %response.ContentType = "application/json"
        
        Try {
                Set sc = ##class(University.Department).%DeleteId(id)
                
                If $$$ISERR(sc) {
                        Set %response.Status = "400 Bad Request"
                        Set error = ##class(%DynamicObject).%New()
                        Set error.error = $System.Status.GetErrorText(sc)
                        Write error.%ToJSON()
                } Else {
                        Set %response.Status = "200 OK"
                        Set result = ##class(%DynamicObject).%New()
                        Set result.message = "Department deleted successfully"
                        Write result.%ToJSON()
                }
        } Catch ex {
                Set %response.Status = "500 Internal Server Error"
                Set error = ##class(%DynamicObject).%New()
                Set error.error = ex.Name _ ": " _ $Get(ex.Data, "Unknown error")
                Write error.%ToJSON()
        }
        
        Quit $$$OK
}

}