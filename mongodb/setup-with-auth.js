// MongoDB Setup Script with Authentication
// Creates database and collections based on class diagram from Practice 3
// This script should be run with authentication

// Connect to MongoDB with authentication
// Run this script as: mongosh -u admin -p admin123 --authenticationDatabase admin < setup-with-auth.js

use university;

// Clear existing collections (if any)
db.faculties.drop();
db.professors.drop();
db.groups.drop();
db.students.drop();
db.courses.drop();

// ============================================
// 1. FACULTIES Collection
// ============================================
// Parent collection - contains embedded departments
db.faculties.insertMany([
  {
    _id: 1,
    name: "Faculty of Computer Science",
    dean: {
      professorId: 1,
      name: "Dr. John Smith",
      academicTitle: "PhD"
    },
    groups: [101, 102, 103],
    courses: [201, 202, 203]
  },
  {
    _id: 2,
    name: "Faculty of Engineering",
    dean: {
      professorId: 2,
      name: "Dr. Mary Johnson",
      academicTitle: "PhD"
    },
    groups: [104, 105],
    courses: [204, 205]
  },
  {
    _id: 3,
    name: "Faculty of Mathematics",
    dean: {
      professorId: 3,
      name: "Dr. Robert Brown",
      academicTitle: "PhD"
    },
    groups: [106, 107],
    courses: [206, 207]
  },
  {
    _id: 4,
    name: "Faculty of Physics",
    dean: {
      professorId: 4,
      name: "Dr. Sarah Williams",
      academicTitle: "PhD"
    },
    groups: [108],
    courses: [208, 209]
  }
]);

// ============================================
// 2. DEPARTMENTS Collection (Embedded in Faculties)
// ============================================
// Embedded as subdocuments in faculties (parent-children relationship)
db.faculties.updateOne(
  { _id: 1 },
  {
    $set: {
      departments: [
        {
          _id: 1,
          name: "Computer Science Department",
          head: {
            professorId: 5,
            name: "Dr. Alice Davis",
            academicTitle: "PhD"
          },
          professors: [5, 6, 7]
        },
        {
          _id: 2,
          name: "Software Engineering Department",
          head: {
            professorId: 8,
            name: "Dr. Bob Wilson",
            academicTitle: "PhD"
          },
          professors: [8, 9]
        }
      ]
    }
  }
);

db.faculties.updateOne(
  { _id: 2 },
  {
    $set: {
      departments: [
        {
          _id: 3,
          name: "Electrical Engineering Department",
          head: {
            professorId: 10,
            name: "Dr. Carol Martinez",
            academicTitle: "PhD"
          },
          professors: [10, 11]
        }
      ]
    }
  }
);

db.faculties.updateOne(
  { _id: 3 },
  {
    $set: {
      departments: [
        {
          _id: 4,
          name: "Applied Mathematics Department",
          head: {
            professorId: 12,
            name: "Dr. David Anderson",
            academicTitle: "PhD"
          },
          professors: [12, 13]
        }
      ]
    }
  }
);

db.faculties.updateOne(
  { _id: 4 },
  {
    $set: {
      departments: [
        {
          _id: 5,
          name: "Theoretical Physics Department",
          head: {
            professorId: 14,
            name: "Dr. Emma Taylor",
            academicTitle: "PhD"
          },
          professors: [14, 15]
        }
      ]
    }
  }
);

// ============================================
// 3. PROFESSORS Collection
// ============================================
// Normalized collection with references
db.professors.insertMany([
  {
    _id: 1,
    name: "Dr. John Smith",
    emailAddress: "john.smith@university.edu",
    phone: {
      operator: "Verizon",
      number: "555-0100"
    },
    academicTitle: "PhD",
    bio: "Expert in Computer Science with 20 years of experience",
    facultyId: 1,
    departmentId: 1,
    courses: [201, 202]
  },
  {
    _id: 2,
    name: "Dr. Mary Johnson",
    emailAddress: "mary.johnson@university.edu",
    phone: {
      operator: "AT&T",
      number: "555-0101"
    },
    academicTitle: "PhD",
    bio: "Leading researcher in Engineering",
    facultyId: 2,
    departmentId: 3,
    courses: [204]
  },
  {
    _id: 3,
    name: "Dr. Robert Brown",
    emailAddress: "robert.brown@university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-0102"
    },
    academicTitle: "PhD",
    bio: "Mathematics professor specializing in algebra",
    facultyId: 3,
    departmentId: 4,
    courses: [206]
  },
  {
    _id: 4,
    name: "Dr. Sarah Williams",
    emailAddress: "sarah.williams@university.edu",
    phone: {
      operator: "Verizon",
      number: "555-0103"
    },
    academicTitle: "PhD",
    bio: "Theoretical physics researcher",
    facultyId: 4,
    departmentId: 5,
    courses: [208]
  },
  {
    _id: 5,
    name: "Dr. Alice Davis",
    emailAddress: "alice.davis@university.edu",
    phone: {
      operator: "AT&T",
      number: "555-0104"
    },
    academicTitle: "PhD",
    bio: "Computer Science department head",
    facultyId: 1,
    departmentId: 1,
    courses: [201, 203]
  },
  {
    _id: 6,
    name: "Dr. James Miller",
    emailAddress: "james.miller@university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-0105"
    },
    academicTitle: "Associate Professor",
    bio: "Database systems expert",
    facultyId: 1,
    departmentId: 1,
    courses: [202]
  },
  {
    _id: 7,
    name: "Dr. Linda Garcia",
    emailAddress: "linda.garcia@university.edu",
    phone: {
      operator: "Verizon",
      number: "555-0106"
    },
    academicTitle: "Assistant Professor",
    bio: "Machine learning specialist",
    facultyId: 1,
    departmentId: 1,
    courses: []
  },
  {
    _id: 8,
    name: "Dr. Bob Wilson",
    emailAddress: "bob.wilson@university.edu",
    phone: {
      operator: "AT&T",
      number: "555-0107"
    },
    academicTitle: "PhD",
    bio: "Software engineering department head",
    facultyId: 1,
    departmentId: 2,
    courses: [203]
  },
  {
    _id: 9,
    name: "Dr. Patricia Moore",
    emailAddress: "patricia.moore@university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-0108"
    },
    academicTitle: "Associate Professor",
    bio: "Software architecture expert",
    facultyId: 1,
    departmentId: 2,
    courses: []
  },
  {
    _id: 10,
    name: "Dr. Carol Martinez",
    emailAddress: "carol.martinez@university.edu",
    phone: {
      operator: "Verizon",
      number: "555-0109"
    },
    academicTitle: "PhD",
    bio: "Electrical engineering department head",
    facultyId: 2,
    departmentId: 3,
    courses: [204, 205]
  },
  {
    _id: 11,
    name: "Dr. Michael Lee",
    emailAddress: "michael.lee@university.edu",
    phone: {
      operator: "AT&T",
      number: "555-0110"
    },
    academicTitle: "Associate Professor",
    bio: "Circuit design specialist",
    facultyId: 2,
    departmentId: 3,
    courses: [205]
  },
  {
    _id: 12,
    name: "Dr. David Anderson",
    emailAddress: "david.anderson@university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-0111"
    },
    academicTitle: "PhD",
    bio: "Applied mathematics department head",
    facultyId: 3,
    departmentId: 4,
    courses: [206, 207]
  },
  {
    _id: 13,
    name: "Dr. Jennifer Thomas",
    emailAddress: "jennifer.thomas@university.edu",
    phone: {
      operator: "Verizon",
      number: "555-0112"
    },
    academicTitle: "Assistant Professor",
    bio: "Statistics expert",
    facultyId: 3,
    departmentId: 4,
    courses: [207]
  },
  {
    _id: 14,
    name: "Dr. Emma Taylor",
    emailAddress: "emma.taylor@university.edu",
    phone: {
      operator: "AT&T",
      number: "555-0113"
    },
    academicTitle: "PhD",
    bio: "Theoretical physics department head",
    facultyId: 4,
    departmentId: 5,
    courses: [208, 209]
  },
  {
    _id: 15,
    name: "Dr. Christopher White",
    emailAddress: "christopher.white@university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-0114"
    },
    academicTitle: "Associate Professor",
    bio: "Quantum mechanics specialist",
    facultyId: 4,
    departmentId: 5,
    courses: [209]
  }
]);

// ============================================
// 4. GROUPS Collection
// ============================================
// Normalized collection with references
db.groups.insertMany([
  {
    _id: 101,
    code: "CS-2024",
    curator: {
      professorId: 5,
      name: "Dr. Alice Davis"
    },
    facultyId: 1,
    studentCount: 25
  },
  {
    _id: 102,
    code: "CS-2023",
    curator: {
      professorId: 6,
      name: "Dr. James Miller"
    },
    facultyId: 1,
    studentCount: 30
  },
  {
    _id: 103,
    code: "SE-2024",
    curator: {
      professorId: 8,
      name: "Dr. Bob Wilson"
    },
    facultyId: 1,
    studentCount: 20
  },
  {
    _id: 104,
    code: "EE-2024",
    curator: {
      professorId: 10,
      name: "Dr. Carol Martinez"
    },
    facultyId: 2,
    studentCount: 22
  },
  {
    _id: 105,
    code: "EE-2023",
    curator: {
      professorId: 11,
      name: "Dr. Michael Lee"
    },
    facultyId: 2,
    studentCount: 28
  },
  {
    _id: 106,
    code: "MATH-2024",
    curator: {
      professorId: 12,
      name: "Dr. David Anderson"
    },
    facultyId: 3,
    studentCount: 18
  },
  {
    _id: 107,
    code: "MATH-2023",
    curator: {
      professorId: 13,
      name: "Dr. Jennifer Thomas"
    },
    facultyId: 3,
    studentCount: 24
  },
  {
    _id: 108,
    code: "PHYS-2024",
    curator: {
      professorId: 14,
      name: "Dr. Emma Taylor"
    },
    facultyId: 4,
    studentCount: 15
  }
]);

// ============================================
// 5. STUDENTS Collection
// ============================================
// Normalized collection with references and embedded phone
db.students.insertMany([
  {
    _id: 1001,
    name: "Alice Johnson",
    emailAddress: "alice.johnson@student.university.edu",
    phone: {
      operator: "Verizon",
      number: "555-1001"
    },
    groupId: 101,
    groupCode: "CS-2024",
    courses: [201, 202],
    enrollmentYear: 2024
  },
  {
    _id: 1002,
    name: "Bob Smith",
    emailAddress: "bob.smith@student.university.edu",
    phone: {
      operator: "AT&T",
      number: "555-1002"
    },
    groupId: 101,
    groupCode: "CS-2024",
    courses: [201, 203],
    enrollmentYear: 2024
  },
  {
    _id: 1003,
    name: "Carol White",
    emailAddress: "carol.white@student.university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-1003"
    },
    groupId: 102,
    groupCode: "CS-2023",
    courses: [202],
    enrollmentYear: 2023
  },
  {
    _id: 1004,
    name: "David Brown",
    emailAddress: "david.brown@student.university.edu",
    phone: {
      operator: "Verizon",
      number: "555-1004"
    },
    groupId: 103,
    groupCode: "SE-2024",
    courses: [203],
    enrollmentYear: 2024
  },
  {
    _id: 1005,
    name: "Emma Davis",
    emailAddress: "emma.davis@student.university.edu",
    phone: {
      operator: "AT&T",
      number: "555-1005"
    },
    groupId: 104,
    groupCode: "EE-2024",
    courses: [204, 205],
    enrollmentYear: 2024
  },
  {
    _id: 1006,
    name: "Frank Miller",
    emailAddress: "frank.miller@student.university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-1006"
    },
    groupId: 105,
    groupCode: "EE-2023",
    courses: [204],
    enrollmentYear: 2023
  },
  {
    _id: 1007,
    name: "Grace Wilson",
    emailAddress: "grace.wilson@student.university.edu",
    phone: {
      operator: "Verizon",
      number: "555-1007"
    },
    groupId: 106,
    groupCode: "MATH-2024",
    courses: [206, 207],
    enrollmentYear: 2024
  },
  {
    _id: 1008,
    name: "Henry Garcia",
    emailAddress: "henry.garcia@student.university.edu",
    phone: {
      operator: "AT&T",
      number: "555-1008"
    },
    groupId: 107,
    groupCode: "MATH-2023",
    courses: [207],
    enrollmentYear: 2023
  },
  {
    _id: 1009,
    name: "Ivy Martinez",
    emailAddress: "ivy.martinez@student.university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-1009"
    },
    groupId: 108,
    groupCode: "PHYS-2024",
    courses: [208, 209],
    enrollmentYear: 2024
  },
  {
    _id: 1010,
    name: "Jack Anderson",
    emailAddress: "jack.anderson@student.university.edu",
    phone: {
      operator: "Verizon",
      number: "555-1010"
    },
    groupId: 101,
    groupCode: "CS-2024",
    courses: [201],
    enrollmentYear: 2024
  },
  {
    _id: 1011,
    name: "Kate Thomas",
    emailAddress: "kate.thomas@student.university.edu",
    phone: {
      operator: "AT&T",
      number: "555-1011"
    },
    groupId: 102,
    groupCode: "CS-2023",
    courses: [202, 203],
    enrollmentYear: 2023
  },
  {
    _id: 1012,
    name: "Leo Jackson",
    emailAddress: "leo.jackson@student.university.edu",
    phone: {
      operator: "T-Mobile",
      number: "555-1012"
    },
    groupId: 103,
    groupCode: "SE-2024",
    courses: [203],
    enrollmentYear: 2024
  }
]);

// ============================================
// 6. COURSES Collection
// ============================================
// Normalized collection with references
db.courses.insertMany([
  {
    _id: 201,
    title: "Introduction to Computer Science",
    credits: 3,
    professorId: 5,
    professorName: "Dr. Alice Davis",
    participants: [1001, 1002, 1010],
    participantCount: 3,
    facultyId: 1
  },
  {
    _id: 202,
    title: "Database Systems",
    credits: 4,
    professorId: 6,
    professorName: "Dr. James Miller",
    participants: [1001, 1003, 1011],
    participantCount: 3,
    facultyId: 1
  },
  {
    _id: 203,
    title: "Software Engineering Principles",
    credits: 3,
    professorId: 8,
    professorName: "Dr. Bob Wilson",
    participants: [1002, 1004, 1011, 1012],
    participantCount: 4,
    facultyId: 1
  },
  {
    _id: 204,
    title: "Electrical Circuits",
    credits: 4,
    professorId: 10,
    professorName: "Dr. Carol Martinez",
    participants: [1005, 1006],
    participantCount: 2,
    facultyId: 2
  },
  {
    _id: 205,
    title: "Digital Electronics",
    credits: 3,
    professorId: 11,
    professorName: "Dr. Michael Lee",
    participants: [1005],
    participantCount: 1,
    facultyId: 2
  },
  {
    _id: 206,
    title: "Linear Algebra",
    credits: 3,
    professorId: 12,
    professorName: "Dr. David Anderson",
    participants: [1007],
    participantCount: 1,
    facultyId: 3
  },
  {
    _id: 207,
    title: "Probability and Statistics",
    credits: 4,
    professorId: 13,
    professorName: "Dr. Jennifer Thomas",
    participants: [1007, 1008],
    participantCount: 2,
    facultyId: 3
  },
  {
    _id: 208,
    title: "Quantum Mechanics",
    credits: 4,
    professorId: 14,
    professorName: "Dr. Emma Taylor",
    participants: [1009],
    participantCount: 1,
    facultyId: 4
  },
  {
    _id: 209,
    title: "Thermodynamics",
    credits: 3,
    professorId: 15,
    professorName: "Dr. Christopher White",
    participants: [1009],
    participantCount: 1,
    facultyId: 4
  }
]);

// Create indexes for better query performance
db.faculties.createIndex({ name: 1 });
db.professors.createIndex({ facultyId: 1 });
db.professors.createIndex({ departmentId: 1 });
db.groups.createIndex({ facultyId: 1 });
db.groups.createIndex({ code: 1 });
db.students.createIndex({ groupId: 1 });
db.students.createIndex({ emailAddress: 1 });
db.courses.createIndex({ professorId: 1 });
db.courses.createIndex({ facultyId: 1 });

print("Database setup completed!");
print("Collections created:");
print("- faculties: " + db.faculties.countDocuments());
print("- professors: " + db.professors.countDocuments());
print("- groups: " + db.groups.countDocuments());
print("- students: " + db.students.countDocuments());
print("- courses: " + db.courses.countDocuments());

