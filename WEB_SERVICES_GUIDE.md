# Web Services and CSP Implementation Guide

## 📋 **Overview**

This guide covers the implementation of:
1. CSP web pages with direct database access
2. RESTful service and client
3. SOAP service and client

All implementations work with the `University.Department` class from Lab 4.

> **📖 For detailed step-by-step setup instructions, see [DETAILED_SETUP_INSTRUCTIONS.md](DETAILED_SETUP_INSTRUCTIONS.md)**

---

## ✅ **1. CSP Web Pages**

### **File**: `csp/DepartmentList.csp`

### **Features**:
- ✅ Direct database access using server-side Cache ObjectScript
- ✅ Displays all departments in a table
- ✅ Buttons for Create, Edit, and Delete
- ✅ Uses REST services for Create/Update/Delete operations

### **Access**:
```
http://localhost:52773/csp/user/DepartmentList.csp
```

### **How It Works**:
1. **Display**: Server-side code uses SQL query (namespace-aware) to display all departments
2. **Create**: Uses REST service `POST /csp/rest/department`
3. **Edit**: Uses REST service `GET /csp/rest/department/:id` and `PUT /csp/rest/department/:id`
4. **Delete**: Uses REST service `DELETE /csp/rest/department/:id`

### **Server-Side Code**:
```objectscript
<script language="Cache" runat="server">
// Server-side code using SQL query (namespace-aware)
Set statement = ##class(%SQL.Statement).%New()
Set sc = statement.%Prepare("SELECT %ID, Name, Head->Name As HeadName, Faculty->Name As FacultyName FROM University.Department ORDER BY Name")

If $$$ISOK(sc) {
    Set result = statement.%Execute()
    While result.%Next() {
        // Render table row with department data
    }
}
</script>
```

---

## ✅ **2. RESTful Service**

### **File**: `src/DepartmentREST.cls`

### **Endpoints**:

| Method | URL | Description |
|--------|-----|-------------|
| GET | `/csp/rest/department` | Get all departments |
| GET | `/csp/rest/department/:id` | Get department by ID |
| POST | `/csp/rest/department` | Create new department |
| PUT | `/csp/rest/department/:id` | Update department |
| DELETE | `/csp/rest/department/:id` | Delete department |

### **Request/Response Format**:

**Create/Update Request** (JSON):
```json
{
    "Name": "Computer Science",
    "HeadID": "1",
    "FacultyID": "1"
}
```

**Response** (JSON):
```json
{
    "id": "1",
    "message": "Department created successfully"
}
```

### **Usage Examples**:

**Get All Departments**:
```bash
curl http://localhost:52773/csp/rest/department
```

**Get Department by ID**:
```bash
curl http://localhost:52773/csp/rest/department/1
```

**Create Department**:
```bash
curl -X POST http://localhost:52773/csp/rest/department \
  -H "Content-Type: application/json" \
  -d '{"Name":"Computer Science","HeadID":"1","FacultyID":"1"}'
```

**Update Department**:
```bash
curl -X PUT http://localhost:52773/csp/rest/department/1 \
  -H "Content-Type: application/json" \
  -d '{"Name":"Updated Name","HeadID":"2","FacultyID":"1"}'
```

**Delete Department**:
```bash
curl -X DELETE http://localhost:52773/csp/rest/department/1
```

---

## ✅ **3. REST Client**

### **File**: `src/RESTClient.cls`

### **Methods**:

- `TestGetAll()` - Test getting all departments
- `TestGet(id)` - Test getting department by ID
- `TestCreate(name, headID, facultyID)` - Test creating department
- `TestUpdate(id, name, headID, facultyID)` - Test updating department
- `TestDelete(id)` - Test deleting department
- `RunAllTests()` - Run all REST tests

### **Usage**:
```objectscript
// Test REST service
Do ##class(University.RESTClient).RunAllTests()

// Create a department
Do ##class(University.RESTClient).TestCreate("Computer Science", "1", "1")

// Update a department
Do ##class(University.RESTClient).TestUpdate("1", "Updated Name", "2", "1")

// Delete a department
Do ##class(University.RESTClient).TestDelete("1")
```

---

## ✅ **4. SOAP Service**

### **File**: `src/DepartmentSOAP.cls`

### **Methods**:

| Method | Parameters | Returns |
|--------|------------|---------|
| `GetAllDepartments()` | - | `%ListOfObjects` (DepartmentInfo) |
| `GetDepartment(id)` | id | `DepartmentInfo` |
| `CreateDepartment(name, headID, facultyID)` | name, headID, facultyID | `%String` (result message) |
| `UpdateDepartment(id, name, headID, facultyID)` | id, name, headID, facultyID | `%String` (result message) |
| `DeleteDepartment(id)` | id | `%String` (result message) |

### **WSDL URL**:
```
http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL
```

### **Service URL**:
```
http://localhost:52773/csp/University.DepartmentSOAP.cls
```

### **Usage in IRIS Terminal**:
```objectscript
// Create SOAP client
Set client = ##class(University.DepartmentSOAP).%New()
Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"

// Get all departments
Set list = client.GetAllDepartments()
Write "Total: ", list.Count(), !

// Get department by ID
Set dept = client.GetDepartment("1")
Write dept.Name, !

// Create department
Set result = client.CreateDepartment("New Department", "1", "1")
Write result, !

// Update department
Set result = client.UpdateDepartment("1", "Updated Name", "2", "1")
Write result, !

// Delete department
Set result = client.DeleteDepartment("1")
Write result, !
```

---

## ✅ **5. SOAP Client**

### **File**: `src/SOAPClient.cls`

### **Methods**:

- `TestGetAll()` - Test getting all departments
- `TestGet(id)` - Test getting department by ID
- `TestCreate(name, headID, facultyID)` - Test creating department
- `TestUpdate(id, name, headID, facultyID)` - Test updating department
- `TestDelete(id)` - Test deleting department
- `RunAllTests()` - Run all SOAP tests

### **Usage**:
```objectscript
// Test SOAP service
Do ##class(University.SOAPClient).RunAllTests()

// Create a department
Do ##class(University.SOAPClient).TestCreate("Computer Science", "1", "1")

// Update a department
Do ##class(University.SOAPClient).TestUpdate("1", "Updated Name", "2", "1")

// Delete a department
Do ##class(University.SOAPClient).TestDelete("1")
```

---

## ✅ **6. DepartmentInfo Class**

### **File**: `src/DepartmentInfo.cls`

Helper class for SOAP service to return department information.

**Properties**:
- `ID` - Department ID
- `Name` - Department name
- `HeadID` - Head (Professor) ID
- `HeadName` - Head name
- `FacultyID` - Faculty ID
- `FacultyName` - Faculty name

---

## 🚀 **Quick Start**

### **1. Compile All Classes**
```objectscript
Do $System.OBJ.LoadDir("/opt/irisbuild/src", "ck", , 1)
```

### **2. Setup CSP File**

**Copy CSP file to IRIS container:**
```bash
docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp
```

**Or configure CSP web application:**
1. Go to **System Administration > Security > Applications > Web Applications**
2. Find or create `/csp/user/` web application
3. Enable it and allow unauthenticated access

### **3. Access CSP Page**
Open browser:
```
http://localhost:52773/csp/user/DepartmentList.csp
```

**Note**: If you get "Not Found", make sure:
- The CSP file is copied to `/usr/irissys/csp/user/` in the container
- The `/csp/user/` web application is enabled
- See `DETAILED_SETUP_INSTRUCTIONS.md` for detailed instructions

### **4. Test REST Service**
```objectscript
Do ##class(University.RESTClient).RunAllTests()
```

### **5. Test SOAP Service**
```objectscript
Do ##class(University.SOAPClient).RunAllTests()
```

### **6. View SOAP WSDL**
Open browser:
```
http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL
```

---

## 📁 **Files Created**

1. **csp/DepartmentList.csp** - CSP web page with direct database access
2. **src/DepartmentREST.cls** - RESTful service
3. **src/DepartmentSOAP.cls** - SOAP service
4. **src/DepartmentInfo.cls** - Helper class for SOAP
5. **src/RESTClient.cls** - REST client for testing
6. **src/SOAPClient.cls** - SOAP client for testing

---

## 🔧 **Configuration**

### **REST Service URL Mapping**

The REST service uses XData UrlMap for routing:
```objectscript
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
```

**Important**: The REST service must be accessed via the web application path:
```
/csp/rest/department
```

**Note**: When Dispatch Class is set in the web application, the routes from XData UrlMap are relative to the web app path (`/csp/rest/`), not the class name. So `/department` becomes `/csp/rest/department`.

If you get a 404 error, you need to configure the web application:
1. Go to **System Administration > Security > Applications > Web Applications**
2. Create or edit the web application `/csp/rest/` with:
   - **Name**: `/csp/rest/`
   - **Namespace**: Your current namespace (e.g., `USER`)
   - **Enable Application**: Checked
   - **Enable**: Select `REST`
   - **Dispatch Class**: `University.DepartmentREST` (This is REQUIRED - set it to your REST service class)
   - **Allowed Authentication Methods**: Check `Unauthenticated` (or configure as needed)
3. Click **Save**

**Note**: The Dispatch Class field is required and must be set to `University.DepartmentREST` for the REST service to work properly.

**If you get a 403 Forbidden error:**
- Make sure **Allowed Authentication Methods** includes `Unauthenticated` (checked)
- Or configure proper authentication if you need security
- The REST service should work with `Unauthenticated` checked for testing

### **CSP File Configuration**

The CSP file `DepartmentList.csp` needs to be accessible to IRIS. 

**For Docker setup:**
1. The `docker-compose.yml` should mount the `csp` directory:
   ```yaml
   volumes:
     - ./csp:/opt/irisbuild/csp
   ```

2. Manually copy the file:
   ```bash
   docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp
   ```

4. Configure the `/csp/user/` web application:
   - Go to **System Administration > Security > Applications > Web Applications**
   - Find or create `/csp/user/`
   - Ensure it's enabled and allows unauthenticated access

**Alternative: Access via class-based CSP**
You can also create a CSP class instead of a file. The current implementation uses a file-based CSP.

### **SOAP Service Configuration**

SOAP service is configured with:
- Service Name: `DepartmentService`
- Namespace: `http://tempuri.org`
- Location: `http://localhost:52773/csp/University.DepartmentSOAP.cls`

---

## ✅ **Requirements Verification**

- [x] CSP web pages created
- [x] Direct database access for displaying objects
- [x] Buttons for Create, Edit, Delete
- [x] RESTful service with CRUD operations
- [x] REST client for testing
- [x] SOAP service with CRUD operations
- [x] SOAP client for testing
- [x] All services work with Department class from Lab 4

---

## 🎉 **Conclusion**

All requirements have been successfully implemented:

✅ **CSP Pages**: Direct database access with Create/Edit/Delete buttons  
✅ **REST Service**: Full CRUD operations with JSON  
✅ **REST Client**: Complete client for testing  
✅ **SOAP Service**: Full CRUD operations with SOAP  
✅ **SOAP Client**: Complete client for testing  

All services are functional and ready to use! 🚀

