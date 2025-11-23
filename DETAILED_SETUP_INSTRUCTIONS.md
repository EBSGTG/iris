# Detailed Setup Instructions for Web Services Lab

This guide provides step-by-step instructions to set up and configure:
- CSP web pages
- RESTful service
- SOAP service

---

## 📋 Prerequisites

1. Docker and Docker Compose installed
2. IRIS container running (`iris-lab`)
3. All classes from Lab 4 compiled in IRIS
4. Access to IRIS Management Portal

---

## 🔧 Step 1: Verify IRIS Container is Running

```bash
docker ps
```

You should see `iris-lab` container running. If not, start it:
```bash
docker-compose up -d
```

---

## 🔧 Step 2: Compile All Classes

Access IRIS terminal:
```bash
docker-compose exec iris iris session iris
```

Or if already in IRIS terminal, compile:
```objectscript
Do $System.OBJ.LoadDir("/opt/irisbuild/src", "ck", , 1)
```

Verify compilation was successful (should see "Load finished successfully").

---

## 🔧 Step 3: Configure REST Service Web Application

### 3.1 Access IRIS Management Portal

1. Open your web browser
2. Navigate to: `http://localhost:52773/csp/sys/UtilHome.csp`
3. Log in with your IRIS credentials (default: `_SYSTEM` / `SYS`)

### 3.2 Navigate to Web Applications

1. Click on **System Administration** (left menu)
2. Click on **Security**
3. Click on **Applications**
4. Click on **Web Applications**

### 3.3 Create/Edit REST Web Application

1. **If `/csp/rest/` doesn't exist:**
   - Click **Create New Web Application**
   - **Name**: Enter `/csp/rest/`
   - Click **Save**

2. **Edit the `/csp/rest/` web application:**
   - Find `/csp/rest/` in the list
   - Click on it to edit

3. **Configure the following settings:**

   **General Settings:**
   - **Name**: `/csp/rest/`
   - **Namespace**: Select `USER` (or your namespace where classes are compiled)
   - **Description**: (optional) `REST Service Application`

   **Enable Application:**
   - ✅ **Enable Application**: Check this box
   - **Enable**: Select `REST` (radio button)
   - **Dispatch Class**: Enter `University.DepartmentREST` ⚠️ **REQUIRED - Must match exactly**
   - **Redirect Empty Path**: Leave unchecked
   - **Use JWT Authentication**: Leave unchecked
   - ✅ **Inbound Web Services**: Check this box

   **Security Settings:**
   - **Resource Required**: Leave empty (or set to `%DB_IRISAPP` with `Use` permission)
   - **Allowed Authentication Methods**:
     - ✅ **Unauthenticated**: Check this box (important for testing)
     - ☐ Password: Leave unchecked (unless you need authentication)
     - ☐ Kerberos: Leave unchecked

   **Session Settings:**
   - Leave default values

4. **Click Save**

**Important Notes**:
- The **Namespace** must match where your `University.DepartmentREST` class is compiled (usually `USER`)
- The **Dispatch Class** must be exactly `University.DepartmentREST` (case-sensitive, no spaces)
- The REST service uses SQL queries which are namespace-aware, so it will find data in the correct namespace

### 3.4 Verify REST Service Configuration

After saving, you should see the web application listed with:
- Status: Enabled
- Type: REST
- Dispatch Class: University.DepartmentREST

---

## 🔧 Step 4: Configure CSP Web Application

### 4.1 Create/Edit CSP Web Application

1. In the same Web Applications page
2. **If `/csp/user/` doesn't exist:**
   - Click **Create New Web Application**
   - **Name**: Enter `/csp/user/`
   - Click **Save**

3. **Edit the `/csp/user/` web application:**
   - Find `/csp/user/` in the list
   - Click on it to edit

4. **Configure the following settings:**

   **General Settings:**
   - **Name**: `/csp/user/`
   - **Namespace**: Select `USER` (or your namespace where classes are compiled)
   - **Description**: (optional) `CSP Application`

   **Enable Application:**
   - ✅ **Enable Application**: Check this box
   - **Enable**: Select `CSP/ZEN` (radio button)
   - **Dispatch Class**: Leave empty
   - ✅ **Inbound Web Services**: Check this box

   **Security Settings:**
   - **Resource Required**: Leave empty
   - **Allowed Authentication Methods**:
     - ✅ **Unauthenticated**: Check this box (important for testing)
     - ☐ Password: Leave unchecked
     - ☐ Kerberos: Leave unchecked

5. **Click Save**

**Important Notes**:
- The **Namespace** should match where your classes are compiled (usually `USER`)
- The CSP page uses SQL queries which are namespace-aware, so it will find data correctly

---

## 🔧 Step 5: Copy CSP File to IRIS Container

### 5.1 Copy the CSP File

From your host machine (PowerShell or Command Prompt):

```bash
docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp
```

### 5.2 Verify File Was Copied

```bash
docker exec iris-lab ls -la /usr/irissys/csp/user/DepartmentList.csp
```

You should see the file listed with its size and permissions.

### 5.3 Set Correct Permissions (if needed)

```bash
docker exec iris-lab chmod 644 /usr/irissys/csp/user/DepartmentList.csp
```

---

## 🔧 Step 6: Test REST Service

### 6.1 Test from IRIS Terminal

In IRIS terminal:
```objectscript
Do ##class(University.RESTClient).RunAllTests()
```

**Expected Output:**
```
========================================
     REST SERVICE CLIENT TESTS
========================================

Testing REST Service - Get All Departments
----------------------------------------
Status: 200
Response: [{"ID":"1","Name":"Computer Science",...}]
```

**If you get 403 Forbidden:**
- Go back to Step 3.3
- Make sure **Unauthenticated** is checked in Allowed Authentication Methods
- Save and try again

**If you get 404 Not Found:**
- Verify Dispatch Class is set to `University.DepartmentREST` (exact match, case-sensitive)
- Make sure the REST service class is compiled
- Check that the web application is enabled
- Verify the namespace matches where classes are compiled

**If you get empty array `[]`:**
- The REST service is working but no data found
- Generate test data: `Do ##class(University.CreateMockData).CreateSimpleMockData()`
- The service uses SQL queries which are namespace-aware, so it should find data in the correct namespace

### 6.2 Test from Browser

Open browser and navigate to:
```
http://localhost:52773/csp/rest/department
```

You should see JSON output with department data (or empty array `[]` if no departments exist).

### 6.3 Test with curl (Optional)

```bash
curl http://localhost:52773/csp/rest/department
```

---

## 🔧 Step 7: Test CSP Page

### 7.1 Access CSP Page

Open browser and navigate to:
```
http://localhost:52773/csp/user/DepartmentList.csp
```

**Expected Result:**
- You should see a web page titled "Department Management"
- A table showing departments (or empty if no data)
- Buttons for Create, Edit, Delete

**If you get "Not Found":**
- Verify the file was copied (Step 5.2)
- Check that `/csp/user/` web application is enabled
- Verify the namespace is set correctly
- Try accessing: `http://localhost:52773/csp/user/` (should show directory listing)

**If you get "403 Forbidden":**
- Go back to Step 4.1
- Make sure **Unauthenticated** is checked in Allowed Authentication Methods
- Save and refresh the page

**If the table is empty but data exists:**
- The CSP page uses SQL queries which are namespace-aware
- Verify the namespace matches where your data is stored
- Generate test data: `Do ##class(University.CreateMockData).CreateSimpleMockData()`
- Refresh the page

---

## 🔧 Step 8: Test SOAP Service

### 8.1 View SOAP WSDL

Open browser and navigate to:
```
http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL
```

You should see the WSDL XML definition.

### 8.2 Test from IRIS Terminal

In IRIS terminal:
```objectscript
Do ##class(University.SOAPClient).RunAllTests()
```

**Expected Output:**
```
========================================
     SOAP SERVICE CLIENT TESTS
========================================

Testing SOAP Service - Get All Departments
----------------------------------------
Total departments: X
  Department Name (ID: 1)
  ...
```

---

## 🔧 Step 9: Generate Test Data (Optional)

If you want to test with actual data:

```objectscript
// Generate sample data
Do ##class(University.GenerateData).GenerateMockData()

// Verify data was created
Set count = 0
Set deptId = ""
For {
    Set deptId = $Order(^University.DepartmentD(deptId))
    Quit:deptId=""
    Set count = count + 1
}
Write "Total departments: ", count, !
```

---

## 🔧 Step 10: Test Full Workflow

### 10.1 Create Department via REST

In IRIS terminal:
```objectscript
Do ##class(University.RESTClient).TestCreate("Test Department", "1", "1")
```

### 10.2 View in CSP Page

1. Open: `http://localhost:52773/csp/user/DepartmentList.csp`
2. You should see the new department in the table
3. Click **Edit** to modify it
4. Click **Delete** to remove it

### 10.3 Test SOAP Operations

```objectscript
// Get all departments
Set client = ##class(University.DepartmentSOAP).%New()
Set client.Location = "http://localhost:52773/csp/University.DepartmentSOAP.cls"
Set list = client.GetAllDepartments()
Write "Total: ", list.Count(), !

// Create a department
Set result = client.CreateDepartment("SOAP Test", "1", "1")
Write result, !
```

---

## 🐛 Troubleshooting

### Problem: REST Service Returns 404

**Solutions:**
1. Verify Dispatch Class is set to `University.DepartmentREST` (exact match, case-sensitive)
2. Check that the REST service class is compiled:
   ```objectscript
   Do $System.OBJ.Load("/opt/irisbuild/src/DepartmentREST.cls", "ck")
   ```
3. Verify web application `/csp/rest/` exists and is enabled
4. Check the URL format: `/csp/rest/department` (not `/csp/rest/University.DepartmentREST/department`)
5. Verify the namespace matches where classes are compiled

### Problem: REST Service Returns 403

**Solutions:**
1. Go to Web Applications → `/csp/rest/`
2. Check **Unauthenticated** in Allowed Authentication Methods
3. Set **Resource Required** to empty or `%DB_IRISAPP` with `Use` permission
4. Save and test again

### Problem: REST Service Returns Empty Array []

**Solutions:**
1. The service is working (Status 200) but no data found
2. Generate test data: `Do ##class(University.CreateMockData).CreateSimpleMockData()`
3. The REST service uses SQL queries which are namespace-aware
4. Verify data exists: Check in IRIS terminal if departments exist
5. The service will find data in the correct namespace automatically

### Problem: CSP Page Not Found

**Solutions:**
1. Verify file was copied:
   ```bash
   docker exec iris-lab ls -la /usr/irissys/csp/user/DepartmentList.csp
   ```
2. Copy the file again if missing:
   ```bash
   docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp
   ```
3. Check `/csp/user/` web application is enabled
4. Try accessing: `http://localhost:52773/csp/user/` (should show directory)

### Problem: CSP Page Returns 403

**Solutions:**
1. Go to Web Applications → `/csp/user/`
2. Check **Unauthenticated** in Allowed Authentication Methods
3. Save and refresh the page

### Problem: CSP Page Shows Empty Table

**Solutions:**
1. The page is loading but no departments displayed
2. Generate test data: `Do ##class(University.CreateMockData).CreateSimpleMockData()`
3. Refresh the page
4. The CSP page uses SQL queries which are namespace-aware
5. Verify data exists in the namespace

### Problem: SOAP Service Not Working

**Solutions:**
1. Verify SOAP class is compiled:
   ```objectscript
   Do $System.OBJ.Load("/opt/irisbuild/src/DepartmentSOAP.cls", "ck")
   ```
2. Check WSDL is accessible: `http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL`
3. Verify the Location URL in SOAP client matches your setup
4. The SOAP service uses SQL queries which are namespace-aware
5. If no data returned, generate test data: `Do ##class(University.CreateMockData).CreateSimpleMockData()`

### Problem: SOAP Client SSLConfiguration Error

**Solutions:**
1. This error occurs if `SSLConfiguration` property is set
2. The property doesn't exist on SOAP service class
3. Remove any `SSLConfiguration` settings from SOAP client code
4. Recompile the SOAP client class

### Problem: JavaScript Errors in CSP Page

**Solutions:**
1. Open browser Developer Tools (F12)
2. Check Console tab for errors
3. Verify REST service URLs in the CSP file match your configuration
4. Make sure REST service is working (test separately)

---

## ✅ Verification Checklist

Use this checklist to verify everything is set up correctly:

- [ ] IRIS container is running
- [ ] All classes are compiled successfully
- [ ] `/csp/rest/` web application exists and is enabled
- [ ] `/csp/rest/` has Dispatch Class: `University.DepartmentREST`
- [ ] `/csp/rest/` allows Unauthenticated access
- [ ] `/csp/user/` web application exists and is enabled
- [ ] `/csp/user/` allows Unauthenticated access
- [ ] CSP file copied to `/usr/irissys/csp/user/DepartmentList.csp`
- [ ] REST service returns 200 (not 403 or 404)
- [ ] CSP page loads without errors
- [ ] SOAP WSDL is accessible
- [ ] SOAP client tests run successfully

---

## 📝 Quick Reference

### Important URLs

- **IRIS Management Portal**: `http://localhost:52773/csp/sys/UtilHome.csp`
- **CSP Page**: `http://localhost:52773/csp/user/DepartmentList.csp`
- **REST Service (Get All)**: `http://localhost:52773/csp/rest/department`
- **SOAP WSDL**: `http://localhost:52773/csp/University.DepartmentSOAP.cls?WSDL`

### Important Commands

```objectscript
// Compile all classes
Do $System.OBJ.LoadDir("/opt/irisbuild/src", "ck", , 1)

// Test REST service
Do ##class(University.RESTClient).RunAllTests()

// Test SOAP service
Do ##class(University.SOAPClient).RunAllTests()

// Generate test data
Do ##class(University.GenerateData).GenerateMockData()
```

### Docker Commands

```bash
# Copy CSP file
docker cp csp/DepartmentList.csp iris-lab:/usr/irissys/csp/user/DepartmentList.csp

# Verify file exists
docker exec iris-lab ls -la /usr/irissys/csp/user/DepartmentList.csp

# Access IRIS terminal
docker-compose exec iris iris session iris
```

---

## 🎉 Success Indicators

You'll know everything is working when:

1. ✅ REST service returns JSON data (Status 200)
2. ✅ CSP page displays departments in a table
3. ✅ You can create/edit/delete departments via the web interface
4. ✅ SOAP service returns department data
5. ✅ All tests pass without errors

---

## 📞 Need Help?

If you encounter issues not covered here:

1. Check IRIS system logs: `http://localhost:52773/csp/sys/op/UtilSysLog.csp`
2. Check web application settings in Management Portal
3. Verify all classes are compiled
4. Test each component separately (REST, CSP, SOAP)
5. Check browser console for JavaScript errors

Good luck! 🚀

