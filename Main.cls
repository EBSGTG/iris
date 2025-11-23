Class University.SampleData Extends %RegisteredObject
{

ClassMethod CreateSampleData() As %Status
{

        Set phone1 = ##class(University.Phone).%New()
        Set phone1.Operator = "Verizon"
        Set phone1.Number = "123-456-7890"


        Set phone2 = ##class(University.Phone).%New()
        Set phone2.Operator = "AT&T"
        Set phone2.Number = "098-765-4321"

        Set faculty1 = ##class(University.Faculty).%New()
        Set faculty1.Name = "Faculty of Engineering"
        Set faculty1.Dean = ##class(University.Professor).%New()
        Set faculty1.Dean.AcademicTitle = "PhD in Electrical Engineering"
        Set faculty1.Dean.Name = "Dr. John Smith"
        Set faculty1.Dean.Bio = "Expert in electrical engineering and AI"
        Set faculty1.Dean.Phone = phone1
        Write faculty1.Dean.%Save()
        Write faculty1.%Save()

        Set faculty2 = ##class(University.Faculty).%New()
        Set faculty2.Name = "Faculty of Science"
        Set faculty2.Dean = ##class(University.Professor).%New()
        Set faculty2.Dean.Name = "Dr. Alice Johnson"
        Set faculty2.Dean.AcademicTitle = "PhD in Chemistry"
        Set faculty2.Dean.Bio = "Researcher in organic chemistry"
        Set faculty2.Dean.Phone = phone2
        Write faculty2.Dean.%Save()
        Write faculty2.%Save()

        Set dept1 = ##class(University.Department).%New()
        Set dept1.Name = "Electrical Engineering"
        Set dept1.Head = faculty1.Dean
        Set dept1.Faculty = faculty1
        Write dept1.%Save()

        Set dept2 = ##class(University.Department).%New()
        Set dept2.Name = "Chemistry"
        Set dept2.Head = faculty2.Dean
        Set dept2.Faculty = faculty2
        Write dept2.%Save()

        Set group1 = ##class(University.GroupInfo).%New()
        Set group1.Code = "ENG101"
        Set group1.Curator = faculty1.Dean
        Set group1.Faculty = faculty1
        Write group1.%Save()

        Set group2 = ##class(University.GroupInfo).%New()
        Set group2.Code = "SCI202"
        Set group2.Curator = faculty2.Dean
        Set group2.Faculty = faculty2
        Write group2.%Save()

        Set professor1 = ##class(University.Professor).%New()
        Set professor1.Name = "Dr. Michael Green"
        Set professor1.AcademicTitle = "PhD in Physics"
        Set professor1.Bio = "Specializes in theoretical physics"
        Set professor1.Department = dept1
        Set professor1.Phone = phone1
        Write professor1.%Save()

        Set professor2 = ##class(University.Professor).%New()
        Set professor2.Name = "Dr. Sarah Brown"
        Set professor2.AcademicTitle = "PhD in Mechanical Engineering"
        Set professor2.Bio = "Expert in robotics"
        Set professor2.Department = dept2
        Set professor2.Phone = phone2
        Write professor2.%Save()

        Set course1 = ##class(University.Course).%New()
        Set course1.Title = "Physics 101"
        Set course1.Credits = 4
        Set course1.Professor = professor1
        Set course1.Participants = ##class(%ListOfObjects).%New()
        Write course1.%Save()

        Set course2 = ##class(University.Course).%New()
        Set course2.Title = "Chemistry 101"
        Set course2.Credits = 3
        Set course2.Professor = professor2
        Set course2.Participants = ##class(%ListOfObjects).%New()
        Write course2.%Save()

        Set student1 = ##class(University.Student).%New()
        Set student1.Name = "Alice Roberts"
        Set student1.Group = group1
        Set student1.Phone = phone1
        Set student1.Courses = ##class(%ListOfDataTypes).%New()
        Do student1.Courses.SetAt(course1, "99")
        Do student1.Courses.SetAt(course2, "60")
        Write student1.%Save()

        Set student2 = ##class(University.Student).%New()
        Set student2.Name = "James Taylor"
        Set student2.Group = group2
        Set student2.Phone = phone2
        Set student2.Courses = ##class(%ListOfDataTypes).%New()
        Do student2.Courses.SetAt(course1, "91")
        Do student2.Courses.SetAt(course2, "76")
        Write student2.%Save()

        Write "All objects created and saved successfully!", !
        Quit $$$OK
}

}
