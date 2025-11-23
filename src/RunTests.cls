Class University.RunTests Extends %RegisteredObject
{

/// Simple test runner that executes all tests directly
ClassMethod RunAllTests() As %Status
{
        Write !, "========================================", !
        Write "     RUNNING ALL UNIT TESTS", !
        Write "========================================", !
        Write !
        
        Set testCase = ##class(University.Tests).%New()
        Set passed = 0
        Set failed = 0
        
        // Run each test method
        Write "Test 1: TestFacultyCreation...", !
        Try {
                Do testCase.TestFacultyCreation()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 2: TestUniqueAndRequiredProperties...", !
        Try {
                Do testCase.TestUniqueAndRequiredProperties()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 3: TestGroupCreation...", !
        Try {
                Do testCase.TestGroupCreation()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 4: TestPhoneCreation...", !
        Try {
                Do testCase.TestPhoneCreation()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 5: TestComputedProperty...", !
        Try {
                Do testCase.TestComputedProperty()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 6: TestStudentCreation...", !
        Try {
                Do testCase.TestStudentCreation()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 7: TestDepartmentRelations...", !
        Try {
                Do testCase.TestDepartmentRelations()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 8: TestDeletionWithChildren...", !
        Try {
                Do testCase.TestDeletionWithChildren()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 9: TestDeletionWithManyRelationships...", !
        Try {
                Do testCase.TestDeletionWithManyRelationships()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 10: TestFacultyDeletion...", !
        Try {
                Do testCase.TestFacultyDeletion()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "Test 11: TestCourseDeletion...", !
        Try {
                Do testCase.TestCourseDeletion()
                Write "  ✓ PASSED", !
                Set passed = passed + 1
        } Catch ex {
                Write "  ✗ FAILED: ", ex.Name, !
                Set failed = failed + 1
        }
        
        Write !, "========================================", !
        Write "     TEST SUMMARY", !
        Write "========================================", !
        Write "  Passed: ", passed, !
        Write "  Failed: ", failed, !
        Write "  Total:  ", (passed + failed), !
        Write "========================================", !
        
        If failed = 0 {
                Write "  ✓ ALL TESTS PASSED!", !
        } Else {
                Write "  ✗ SOME TESTS FAILED", !
        }
        Write "========================================", !
        
        Quit $$$OK
}

}
