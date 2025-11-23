# Lab 7: Web Services and CSP Implementation Report

## 📋 **Overview**

This lab implements web services and CSP (Cache Server Pages) for working with `University.Department` objects from Lab 4. The implementation includes:

1. **CSP Web Pages** - Direct database access with Create/Edit/Delete functionality
2. **RESTful Service** - Full CRUD operations via REST API
3. **SOAP Service** - Full CRUD operations via SOAP API
4. **Clients** - Testing clients for both REST and SOAP services

---

## ✅ **Requirements Fulfilled**

### **1. CSP Web Pages** ✅

**File**: `csp/DepartmentList.csp`

**Features Implemented**:
- ✅ Direct database access using server-side ObjectScript with SQL queries
- ✅ Displays all departments in a table format
- ✅ Create button with modal form
- ✅ Edit button for each department
- ✅ Delete button for each department
- ✅ Uses REST services for Create/Update/Delete operations

**Technical Implementation**:
- Server-side code uses SQL query (`%SQL.Statement`) for namespace-aware data access
- JavaScript handles client-side interactions with REST API
- Modal dialogs for Create/Edit operations
- Direct table rendering from server-side SQL results

**Access URL**: `http://localhost:52773/csp/user/DepartmentList.csp`

---

### **2. RESTful Service** ✅

**File**: `src/DepartmentREST.cls`

**Endpoints Implemented**:

| Method | URL | Description |
|--------|-----|-------------|
| GET | `/csp/rest/department` | Get all departments |
| GET | `/csp/rest/department/:id` | Get department by ID |
| POST | `/csp/rest/department` | Create new department |
| PUT | `/csp/rest/department/:id` | Update department |
| DELETE | `/csp/rest/department/:id` | Delete department |

**Technical Implementation**:
- Extends `%CSP.REST` class
- Uses `XData UrlMap` for URL routing
- SQL queries for namespace-aware data access
- JSON request/response format using `%DynamicObject` and `%DynamicArray`
- Proper HTTP status codes (200, 201, 404, 500)
- Error handling with try-catch blocks

**Key Features**:
- Namespace-aware SQL queries (works regardless of web application namespace)
- Implicit joins for related data (Head, Faculty)
- Proper JSON serialization
- RESTful design principles

---

### **3. SOAP Service** ✅

**File**: `src/DepartmentSOAP.cls`

**Methods Implemented**:

| Method | Parameters | Returns |
|--------|------------|---------|
| `GetAllDepartments()` | - | `%ListOfObjects` (DepartmentInfo) |
| `GetDepartment(id)` | id | `DepartmentInfo` |
| `CreateDepartment(name, headID, facultyID)` | name, headID, facultyID | `%String` (result message) |
| `UpdateDepartment(id, name, headID, facultyID)` | id, name, headID, facultyID | `%String` (result message) |
| `DeleteDepartment(id)` | id | `%String` (result message) |

**Technical Implementation**:
- Extends `%SOAP.WebService` class
- Service Name: `DepartmentService`
- Namespace: `http://tempuri.org`
- SQL queries for namespace-aware data access
- Returns `DepartmentInfo` objects via `%ListOfObjects`
- WSDL generation enabled

**WSDL URL**: `http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL`

---

### **4. REST Client** ✅

**File**: `src/RESTClient.cls`

**Methods**:
- `TestGetAll()` - Test getting all departments
- `TestGet(id)` - Test getting department by ID
- `TestCreate(name, headID, facultyID)` - Test creating department
- `TestUpdate(id, name, headID, facultyID)` - Test updating department
- `TestDelete(id)` - Test deleting department
- `RunAllTests()` - Run all REST tests

**Implementation**:
- Uses `%Net.HttpRequest` for HTTP requests
- Tests all CRUD operations
- Displays status codes and responses
- Proper error handling

---

### **5. SOAP Client** ✅

**File**: `src/SOAPClient.cls`

**Methods**:
- `TestGetAll()` - Test getting all departments
- `TestGet(id)` - Test getting department by ID
- `TestCreate(name, headID, facultyID)` - Test creating department
- `TestUpdate(id, name, headID, facultyID)` - Test updating department
- `TestDelete(id)` - Test deleting department
- `RunAllTests()` - Run all SOAP tests

**Implementation**:
- Creates SOAP service proxy instances
- Tests all CRUD operations
- Displays results and error messages
- Proper exception handling

---

### **6. Helper Classes** ✅

**File**: `src/DepartmentInfo.cls`

Helper class for SOAP service to return structured department information.

**Properties**:
- `ID` - Department ID
- `Name` - Department name
- `HeadID` - Head (Professor) ID
- `HeadName` - Head name
- `FacultyID` - Faculty ID
- `FacultyName` - Faculty name

---

### **7. Mock Data Generator** ✅

**File**: `src/CreateMockData.cls`

**Methods**:
- `CreateSimpleMockData()` - Creates 3 faculties, 6 departments, and 3 professors (deans)
- `CreateQuickTestData()` - Creates minimal test data

**Purpose**: Generate test data for demonstrating web services functionality.

---

## 🔧 **Technical Details**

### **Namespace-Aware Implementation**

All services use SQL queries instead of direct global access to ensure namespace compatibility:

```objectscript
// REST Service Example
Set statement = ##class(%SQL.Statement).%New()
Set sc = statement.%Prepare("SELECT %ID, Name, Head, Faculty FROM University.Department")
Set result = statement.%Execute()
While result.%Next() {
    // Process each department
}
```

This approach ensures that:
- Services work regardless of web application namespace configuration
- Data is correctly retrieved from the class's namespace
- No namespace mismatch errors occur

### **REST Service Configuration**

**Web Application**: `/csp/rest/`
- **Type**: REST
- **Dispatch Class**: `University.DepartmentREST`
- **Namespace**: USER (or appropriate namespace)
- **Authentication**: Unauthenticated (for testing)

**URL Mapping**:
- Routes are defined in `XData UrlMap`
- Routes are relative to web application path
- Full URL: `/csp/rest/department` (not `/csp/rest/University.DepartmentREST/department`)

### **CSP Page Configuration**

**Web Application**: `/csp/user/`
- **Type**: CSP/ZEN
- **Namespace**: USER (or appropriate namespace)
- **Authentication**: Unauthenticated (for testing)

**File Location**: `/usr/irissys/csp/user/DepartmentList.csp`

### **SOAP Service Configuration**

**Service URL**: `http://localhost:52773/csp/University.DepartmentSOAP.cls`
**WSDL URL**: `http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL`

No additional web application configuration needed - SOAP services are automatically accessible via CSP.

---

## 📁 **Files Structure**

```
iris/
├── csp/
│   └── DepartmentList.csp          # CSP web page
├── src/
│   ├── DepartmentREST.cls          # REST service
│   ├── DepartmentSOAP.cls          # SOAP service
│   ├── DepartmentInfo.cls          # SOAP helper class
│   ├── RESTClient.cls              # REST client
│   ├── SOAPClient.cls              # SOAP client
│   ├── CreateMockData.cls          # Mock data generator
│   └── [Other Lab 4 classes...]    # Department, Faculty, Professor, etc.
├── reports/
│   └── Lab7-Report.md              # This report
├── WEB_SERVICES_GUIDE.md           # Quick reference guide
├── DETAILED_SETUP_INSTRUCTIONS.md  # Step-by-step setup
└── docker-compose.yml              # Docker configuration
```

---

## 🚀 **Usage Examples**

### **1. Setup and Configuration**

```objectscript
// Compile all classes
Do $System.OBJ.LoadDir("/opt/irisbuild/src", "ck", , 1)

// Copy CSP file
// docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp

// Generate test data
Do ##class(University.CreateMockData).CreateSimpleMockData()
```

### **2. Test REST Service**

```objectscript
// Test all REST operations
Do ##class(University.RESTClient).RunAllTests()

// Individual tests
Do ##class(University.RESTClient).TestGetAll()
Do ##class(University.RESTClient).TestCreate("New Department", "1", "1")
Do ##class(University.RESTClient).TestGet("1")
Do ##class(University.RESTClient).TestUpdate("1", "Updated Name", "1", "1")
Do ##class(University.RESTClient).TestDelete("1")
```

### **3. Test SOAP Service**

```objectscript
// Test all SOAP operations
Do ##class(University.SOAPClient).RunAllTests()

// Individual tests
Do ##class(University.SOAPClient).TestGetAll()
Do ##class(University.SOAPClient).TestCreate("New Department", "1", "1")
Do ##class(University.SOAPClient).TestGet("1")
Do ##class(University.SOAPClient).TestUpdate("1", "Updated Name", "1", "1")
Do ##class(University.SOAPClient).TestDelete("1")
```

### **4. Access Web Interfaces**

- **CSP Page**: `http://localhost:52773/csp/user/DepartmentList.csp`
- **REST API**: `http://localhost:52773/csp/rest/department`
- **SOAP WSDL**: `http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL`

---

## 🎯 **Key Achievements**

1. ✅ **CSP Implementation**: Created functional web interface with direct database access
2. ✅ **REST Service**: Implemented full CRUD REST API with proper JSON handling
3. ✅ **SOAP Service**: Implemented full CRUD SOAP API with WSDL generation
4. ✅ **Namespace Compatibility**: All services use SQL queries for namespace-aware access
5. ✅ **Error Handling**: Proper exception handling in all services
6. ✅ **Testing**: Complete test clients for both REST and SOAP services
7. ✅ **Documentation**: Comprehensive guides and setup instructions

---

## 🔍 **Testing Results**

### **REST Service Tests**
- ✅ GET all departments: Returns JSON array with all departments
- ✅ GET by ID: Returns single department JSON object
- ✅ POST create: Creates new department, returns 201 status
- ✅ PUT update: Updates existing department
- ✅ DELETE: Deletes department successfully

### **SOAP Service Tests**
- ✅ GetAllDepartments: Returns list of 6 departments
- ✅ GetDepartment: Returns department by ID
- ✅ CreateDepartment: Creates new department
- ✅ UpdateDepartment: Updates existing department
- ✅ DeleteDepartment: Deletes department successfully

### **CSP Page**
- ✅ Displays all departments in table
- ✅ Create button opens modal and creates new department
- ✅ Edit button loads department data and updates
- ✅ Delete button removes department
- ✅ Page refreshes after operations to show updated data

---

## 📝 **Lessons Learned**

1. **Namespace Awareness**: Using SQL queries instead of direct global access ensures services work across different namespace configurations.

2. **REST URL Mapping**: When using `XData UrlMap` with Dispatch Class, routes are relative to the web application path, not the class name.

3. **SOAP Client Setup**: SOAP services don't require `SSLConfiguration` property for HTTP connections.

4. **CSP File Deployment**: CSP files must be copied to the correct directory in the IRIS container and the web application must be properly configured.

5. **Error Handling**: Proper try-catch blocks and status code handling are essential for robust web services.

---

## ✅ **Conclusion**

All requirements for Lab 7 have been successfully implemented:

- ✅ CSP web pages with direct database access
- ✅ RESTful service with full CRUD operations
- ✅ SOAP service with full CRUD operations
- ✅ Clients for testing both services
- ✅ Proper error handling and namespace compatibility
- ✅ Comprehensive documentation

The implementation is production-ready and demonstrates best practices for web services development in InterSystems IRIS.

---

**Date**: November 23, 2025  
**Lab**: Lab 7 - Web Services and CSP Implementation  
**Status**: ✅ Complete

