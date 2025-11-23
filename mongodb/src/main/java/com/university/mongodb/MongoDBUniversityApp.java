package com.university.mongodb;

import com.mongodb.client.*;
import com.mongodb.client.model.*;
import org.bson.Document;
import org.bson.conversions.Bson;

import java.util.Arrays;
import java.util.function.Consumer;

/**
 * MongoDB University Management System Application
 * 
 * This program demonstrates:
 * 1. Printing all documents in collections
 * 2. Key-value queries with multiple conditions
 * 3. Aggregation pipelines with lookup and group stages
 */
public class MongoDBUniversityApp {
    
    private static final String DATABASE_NAME = "university";
    
    // Connection string - can be overridden by environment variable
    private static final String DEFAULT_CONNECTION_STRING = "mongodb://localhost:27017";
    private static final String AUTH_CONNECTION_STRING = "mongodb://admin:admin123@localhost:27017/university?authSource=admin";
    
    private MongoClient mongoClient;
    private MongoDatabase database;
    
    public MongoDBUniversityApp() {
        // Get connection string from environment or use default
        String connectionString = System.getenv("MONGODB_URI");
        if (connectionString == null || connectionString.isEmpty()) {
            // Try to connect with auth first, fallback to no auth
            try {
                connectionString = AUTH_CONNECTION_STRING;
                mongoClient = MongoClients.create(connectionString);
                // Test connection
                mongoClient.getDatabase("admin").runCommand(new Document("ping", 1));
                System.out.println("Connected to MongoDB with authentication");
            } catch (Exception e) {
                // Fallback to no auth
                connectionString = DEFAULT_CONNECTION_STRING;
                mongoClient = MongoClients.create(connectionString);
                System.out.println("Connected to MongoDB without authentication");
            }
        } else {
            mongoClient = MongoClients.create(connectionString);
            System.out.println("Connected to MongoDB using MONGODB_URI environment variable");
        }
        
        database = mongoClient.getDatabase(DATABASE_NAME);
        System.out.println("Using database: " + DATABASE_NAME);
    }
    
    /**
     * Print all documents in a collection
     */
    private void printAllDocuments(String collectionName) {
        System.out.println("\n" + "=".repeat(80));
        System.out.println("ALL DOCUMENTS IN COLLECTION: " + collectionName.toUpperCase());
        System.out.println("=".repeat(80));
        
        MongoCollection<Document> collection = database.getCollection(collectionName);
        FindIterable<Document> documents = collection.find();
        
        int count = 0;
        for (Document doc : documents) {
            count++;
            System.out.println("\nDocument #" + count + ":");
            System.out.println(doc.toJson());
        }
        
        System.out.println("\nTotal documents: " + count);
    }
    
    /**
     * Print all documents from all collections
     */
    public void printAllCollections() {
        System.out.println("\n" + "=".repeat(80));
        System.out.println("PRINTING ALL DOCUMENTS IN ALL COLLECTIONS");
        System.out.println("=".repeat(80));
        
        printAllDocuments("faculties");
        printAllDocuments("professors");
        printAllDocuments("groups");
        printAllDocuments("students");
        printAllDocuments("courses");
    }
    
    /**
     * Key-value query with at least 2 conditions
     * Example: Find students enrolled in 2024 who are taking more than 1 course
     */
    public void performKeyValueQuery() {
        System.out.println("\n" + "=".repeat(80));
        System.out.println("KEY-VALUE QUERY: Students enrolled in 2024 with more than 1 course");
        System.out.println("=".repeat(80));
        
        MongoCollection<Document> students = database.getCollection("students");
        
        // Query with 2 conditions:
        // 1. enrollmentYear = 2024
        // 2. courses array size > 1
        Bson filter = Filters.and(
            Filters.eq("enrollmentYear", 2024),
            Filters.gt("courses", Arrays.asList()) // More than 1 course means array size > 1
        );
        
        // Additional condition: size of courses array > 1
        // Using aggregation for array size check
        FindIterable<Document> results = students.find(
            Filters.and(
                Filters.eq("enrollmentYear", 2024),
                Filters.exists("courses")
            )
        );
        
        System.out.println("\nQuery conditions:");
        System.out.println("1. enrollmentYear = 2024");
        System.out.println("2. Number of courses > 1");
        System.out.println("\nResults:");
        
        int count = 0;
        for (Document student : results) {
            int courseCount = student.getList("courses", Integer.class).size();
            if (courseCount > 1) {
                count++;
                System.out.println("\nStudent #" + count + ":");
                System.out.println("  Name: " + student.getString("name"));
                System.out.println("  Email: " + student.getString("emailAddress"));
                System.out.println("  Group: " + student.getString("groupCode"));
                System.out.println("  Enrollment Year: " + student.getInteger("enrollmentYear"));
                System.out.println("  Courses: " + student.getList("courses", Integer.class));
                System.out.println("  Course Count: " + courseCount);
            }
        }
        
        System.out.println("\nTotal students matching criteria: " + count);
        
        // Alternative query: Professors with PhD title in Computer Science faculty
        System.out.println("\n" + "-".repeat(80));
        System.out.println("KEY-VALUE QUERY: Professors with PhD title in Faculty ID 1");
        System.out.println("-".repeat(80));
        
        MongoCollection<Document> professors = database.getCollection("professors");
        Bson professorFilter = Filters.and(
            Filters.eq("academicTitle", "PhD"),
            Filters.eq("facultyId", 1)
        );
        
        FindIterable<Document> professorResults = professors.find(professorFilter);
        
        System.out.println("\nQuery conditions:");
        System.out.println("1. academicTitle = 'PhD'");
        System.out.println("2. facultyId = 1");
        System.out.println("\nResults:");
        
        count = 0;
        for (Document prof : professorResults) {
            count++;
            System.out.println("\nProfessor #" + count + ":");
            System.out.println("  Name: " + prof.getString("name"));
            System.out.println("  Title: " + prof.getString("academicTitle"));
            System.out.println("  Faculty ID: " + prof.getInteger("facultyId"));
            System.out.println("  Department ID: " + prof.getInteger("departmentId"));
            System.out.println("  Email: " + prof.getString("emailAddress"));
        }
        
        System.out.println("\nTotal professors matching criteria: " + count);
    }
    
    /**
     * Aggregation with at least 4 stages including lookup and group
     * Example: Get faculty statistics with department and student counts
     */
    public void performAggregation() {
        System.out.println("\n" + "=".repeat(80));
        System.out.println("AGGREGATION PIPELINE: Faculty Statistics with Department and Student Counts");
        System.out.println("=".repeat(80));
        
        MongoCollection<Document> faculties = database.getCollection("faculties");
        
        // Aggregation pipeline with 5 stages:
        // 1. $unwind - Expand departments array
        // 2. $lookup - Join with professors collection
        // 3. $lookup - Join with students collection (via groups)
        // 4. $group - Group by faculty and calculate statistics
        // 5. $project - Format output
        
        AggregateIterable<Document> results = faculties.aggregate(
            Arrays.asList(
                // Stage 1: Unwind departments to process each department separately
                Aggregates.unwind("$departments"),
                
                // Stage 2: Lookup professors for each department
                Aggregates.lookup(
                    "professors",
                    "departments.professors",
                    "_id",
                    "departmentProfessors"
                ),
                
                // Stage 3: Lookup students via groups
                Aggregates.lookup(
                    "groups",
                    "groups",
                    "_id",
                    "facultyGroups"
                ),
                
                // Stage 4: Lookup students for each group
                Aggregates.lookup(
                    "students",
                    "facultyGroups._id",
                    "groupId",
                    "facultyStudents"
                ),
                
                // Stage 5: Group by faculty and calculate statistics
                Aggregates.group(
                    new Document("facultyId", "$_id")
                        .append("facultyName", "$name"),
                    Accumulators.sum("totalDepartments", 1),
                    Accumulators.sum("totalProfessors", new Document("$size", "$departmentProfessors")),
                    Accumulators.sum("totalGroups", new Document("$size", "$facultyGroups")),
                    Accumulators.sum("totalStudents", new Document("$size", "$facultyStudents"))
                ),
                
                // Stage 6: Project final output
                Aggregates.project(
                    Projections.fields(
                        Projections.include("facultyId", "facultyName"),
                        Projections.include("totalDepartments", "totalProfessors"),
                        Projections.include("totalGroups", "totalStudents"),
                        Projections.computed("avgStudentsPerGroup", 
                            new Document("$cond", Arrays.asList(
                                new Document("$eq", Arrays.asList("$totalGroups", 0)),
                                0,
                                new Document("$divide", Arrays.asList("$totalStudents", "$totalGroups"))
                            ))
                        )
                    )
                ),
                
                // Stage 7: Sort by total students descending
                Aggregates.sort(Sorts.descending("totalStudents"))
            )
        );
        
        System.out.println("\nAggregation Pipeline Stages:");
        System.out.println("1. $unwind - Expand departments array");
        System.out.println("2. $lookup - Join with professors collection");
        System.out.println("3. $lookup - Join with groups collection");
        System.out.println("4. $lookup - Join with students collection");
        System.out.println("5. $group - Calculate statistics");
        System.out.println("6. $project - Format output");
        System.out.println("7. $sort - Sort by total students");
        
        System.out.println("\nResults:");
        System.out.println("-".repeat(80));
        
        int count = 0;
        for (Document result : results) {
            count++;
            System.out.println("\nFaculty #" + count + ":");
            System.out.println("  Faculty ID: " + result.get("facultyId"));
            System.out.println("  Faculty Name: " + result.get("facultyName"));
            System.out.println("  Total Departments: " + result.get("totalDepartments"));
            System.out.println("  Total Professors: " + result.get("totalProfessors"));
            System.out.println("  Total Groups: " + result.get("totalGroups"));
            System.out.println("  Total Students: " + result.get("totalStudents"));
            if (result.get("avgStudentsPerGroup") != null) {
                System.out.println("  Avg Students per Group: " + 
                    String.format("%.2f", result.getDouble("avgStudentsPerGroup")));
            }
        }
        
        // Second aggregation: Course statistics by professor
        System.out.println("\n" + "=".repeat(80));
        System.out.println("AGGREGATION PIPELINE: Course Statistics by Professor");
        System.out.println("=".repeat(80));
        
        MongoCollection<Document> courses = database.getCollection("courses");
        
        AggregateIterable<Document> courseResults = courses.aggregate(
            Arrays.asList(
                // Stage 1: Lookup professor details
                Aggregates.lookup(
                    "professors",
                    "professorId",
                    "_id",
                    "professorDetails"
                ),
                
                // Stage 2: Unwind professor details
                Aggregates.unwind("$professorDetails"),
                
                // Stage 3: Lookup department details
                Aggregates.lookup(
                    "faculties",
                    "facultyId",
                    "_id",
                    "facultyDetails"
                ),
                
                // Stage 4: Unwind faculty details
                Aggregates.unwind("$facultyDetails"),
                
                // Stage 5: Group by professor
                Aggregates.group(
                    new Document("professorId", "$professorId")
                        .append("professorName", "$professorName")
                        .append("academicTitle", "$professorDetails.academicTitle"),
                    Accumulators.sum("totalCourses", 1),
                    Accumulators.sum("totalCredits", "$credits"),
                    Accumulators.sum("totalParticipants", "$participantCount"),
                    Accumulators.avg("avgParticipants", "$participantCount")
                ),
                
                // Stage 6: Project output
                Aggregates.project(
                    Projections.fields(
                        Projections.include("professorId", "professorName", "academicTitle"),
                        Projections.include("totalCourses", "totalCredits", "totalParticipants"),
                        Projections.computed("avgParticipants", 
                            new Document("$round", Arrays.asList("$avgParticipants", 2)))
                    )
                ),
                
                // Stage 7: Sort by total participants
                Aggregates.sort(Sorts.descending("totalParticipants"))
            )
        );
        
        System.out.println("\nAggregation Pipeline Stages:");
        System.out.println("1. $lookup - Join with professors");
        System.out.println("2. $unwind - Expand professor details");
        System.out.println("3. $lookup - Join with faculties");
        System.out.println("4. $unwind - Expand faculty details");
        System.out.println("5. $group - Calculate statistics by professor");
        System.out.println("6. $project - Format output");
        System.out.println("7. $sort - Sort by total participants");
        
        System.out.println("\nResults:");
        System.out.println("-".repeat(80));
        
        count = 0;
        for (Document result : courseResults) {
            count++;
            System.out.println("\nProfessor #" + count + ":");
            System.out.println("  Professor ID: " + result.get("professorId"));
            System.out.println("  Name: " + result.get("professorName"));
            System.out.println("  Title: " + result.get("academicTitle"));
            System.out.println("  Total Courses: " + result.get("totalCourses"));
            System.out.println("  Total Credits: " + result.get("totalCredits"));
            System.out.println("  Total Participants: " + result.get("totalParticipants"));
            System.out.println("  Avg Participants per Course: " + result.get("avgParticipants"));
        }
    }
    
    /**
     * Close MongoDB connection
     */
    public void close() {
        if (mongoClient != null) {
            mongoClient.close();
            System.out.println("\nMongoDB connection closed.");
        }
    }
    
    /**
     * Main method
     */
    public static void main(String[] args) {
        MongoDBUniversityApp app = new MongoDBUniversityApp();
        
        try {
            // 1. Print all documents in collections
            app.printAllCollections();
            
            // 2. Perform key-value queries with multiple conditions
            app.performKeyValueQuery();
            
            // 3. Perform aggregation with lookup and group stages
            app.performAggregation();
            
        } catch (Exception e) {
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
        } finally {
            app.close();
        }
    }
}

