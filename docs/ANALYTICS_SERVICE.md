# Analytics Service Documentation

## Overview

The Analytics Service tracks user progress, class performance, and generates reports for teachers, directors, and administrators. It provides RESTful APIs for retrieving analytics data and dashboards.

## Technologies

- Spring Boot
- PostgreSQL
- JPA/Hibernate
- Spring Validation

## API Endpoints

### User Progress

#### Create User Progress
- **Endpoint**: `POST /api/analytics/user-progress`
- **Description**: Creates a new user progress record
- **Request Body**:
  ```json
  {
    "userId": 1,
    "subject": "Mathematics",
    "skillLevel": "BEGINNER",
    "progressPercentage": 75.00,
    "timeSpent": 120
  }
  ```
- **Response**: The created user progress object

#### Get User Progress by User ID
- **Endpoint**: `GET /api/analytics/user-progress/user/{userId}`
- **Description**: Retrieves all progress records for a user
- **Response**: Array of user progress objects

#### Get User Progress by Subject
- **Endpoint**: `GET /api/analytics/user-progress/subject/{subject}`
- **Description**: Retrieves all progress records for a subject
- **Response**: Array of user progress objects

#### Update User Progress
- **Endpoint**: `PUT /api/analytics/user-progress/{id}`
- **Description**: Updates a user progress record
- **Request Body**: Updated progress fields
- **Response**: The updated user progress object

#### Delete User Progress
- **Endpoint**: `DELETE /api/analytics/user-progress/{id}`
- **Description**: Deletes a user progress record
- **Response**:
  ```json
  {
    "message": "User progress deleted successfully"
  }
  ```

### Class Performance

#### Create Class Performance
- **Endpoint**: `POST /api/analytics/class-performance`
- **Description**: Creates a new class performance record
- **Request Body**:
  ```json
  {
    "classId": 1,
    "className": "Class A",
    "subject": "Mathematics",
    "averageProgress": 70.00,
    "studentCount": 25,
    "completedAssessments": 20,
    "averageScore": 75.00
  }
  ```
- **Response**: The created class performance object

#### Get Class Performance by Class ID
- **Endpoint**: `GET /api/analytics/class-performance/class/{classId}`
- **Description**: Retrieves all performance records for a class
- **Response**: Array of class performance objects

#### Get Class Performance by Subject
- **Endpoint**: `GET /api/analytics/class-performance/subject/{subject}`
- **Description**: Retrieves all performance records for a subject
- **Response**: Array of class performance objects

#### Update Class Performance
- **Endpoint**: `PUT /api/analytics/class-performance/{id}`
- **Description**: Updates a class performance record
- **Request Body**: Updated performance fields
- **Response**: The updated class performance object

#### Delete Class Performance
- **Endpoint**: `DELETE /api/analytics/class-performance/{id}`
- **Description**: Deletes a class performance record
- **Response**:
  ```json
  {
    "message": "Class performance deleted successfully"
  }
  ```

## Database Schema

The Analytics Service uses a PostgreSQL database with the following tables:

```sql
CREATE TABLE user_progress (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    skill_level VARCHAR(50) NOT NULL,
    progress_percentage DECIMAL(5,2) NOT NULL,
    time_spent INTEGER NOT NULL,
    last_activity TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE class_performance (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL,
    class_name VARCHAR(255) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    average_progress DECIMAL(5,2) NOT NULL,
    student_count INTEGER NOT NULL,
    completed_assessments INTEGER NOT NULL,
    average_score DECIMAL(5,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

## Analytics Data

### User Progress Metrics

1. **Progress Percentage**: Overall completion percentage for a subject
2. **Time Spent**: Total time spent on a subject
3. **Skill Level**: Current skill level (BEGINNER, INTERMEDIATE, ADVANCED)
4. **Last Activity**: Timestamp of last activity

### Class Performance Metrics

1. **Average Progress**: Average progress percentage for the class
2. **Student Count**: Number of students in the class
3. **Completed Assessments**: Number of assessments completed
4. **Average Score**: Average score across all assessments

## Reporting Features

The Analytics Service supports generating reports for:

1. **Individual Student Progress**: Detailed progress reports for each student
2. **Class Performance**: Performance overview for entire classes
3. **Subject Analysis**: Performance analysis by subject
4. **Time-based Trends**: Progress tracking over time

## Configuration

The service can be configured through the `application.yml` file:

```yaml
server:
  port: 8085

spring:
  application:
    name: analytics-service
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_analytics
    username: postgres
    password: admin
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/