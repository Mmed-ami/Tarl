# User Service Documentation

## Overview

The User Service is responsible for user authentication, authorization, and profile management. It provides RESTful APIs for user registration, login, and profile management.

## Technologies

- Spring Boot
- Spring Security
- JWT (JSON Web Tokens)
- PostgreSQL
- BCrypt for password encryption

## API Endpoints

### Authentication

#### Register User
- **Endpoint**: `POST /api/auth/register`
- **Description**: Registers a new user
- **Request Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe",
    "role": "STUDENT"
  }
  ```
- **Response**:
  ```json
  {
    "token": "jwt_token",
    "refreshToken": "refresh_token",
    "userId": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "STUDENT"
  }
  ```

#### Login User
- **Endpoint**: `POST /api/auth/login`
- **Description**: Authenticates a user
- **Request Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "password123"
  }
  ```
- **Response**:
  ```json
  {
    "token": "jwt_token",
    "refreshToken": "refresh_token",
    "userId": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "STUDENT"
  }
  ```

#### Refresh Token
- **Endpoint**: `POST /api/auth/refresh`
- **Description**: Refreshes JWT token
- **Headers**: `Authorization: Bearer refresh_token`
- **Response**:
  ```json
  {
    "token": "new_jwt_token",
    "refreshToken": "new_refresh_token",
    "userId": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "STUDENT"
  }
  ```

#### Logout User
- **Endpoint**: `POST /api/auth/logout`
- **Description**: Logs out a user
- **Headers**: `Authorization: Bearer jwt_token`
- **Response**:
  ```json
  {
    "message": "Déconnexion réussie"
  }
  ```

### User Management

#### Get User Profile
- **Endpoint**: `GET /api/users/profile`
- **Description**: Retrieves authenticated user's profile
- **Headers**: `Authorization: Bearer jwt_token`
- **Response**:
  ```json
  {
    "id": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "STUDENT",
    "createdAt": "2023-01-01T00:00:00Z",
    "lastLogin": "2023-01-01T00:00:00Z"
  }
  ```

#### Update User Profile
- **Endpoint**: `PUT /api/users/profile`
- **Description**: Updates user profile
- **Headers**: `Authorization: Bearer jwt_token`
- **Request Body**:
  ```json
  {
    "firstName": "Jane",
    "lastName": "Smith"
  }
  ```
- **Response**:
  ```json
  {
    "id": 1,
    "email": "user@example.com",
    "firstName": "Jane",
    "lastName": "Smith",
    "role": "STUDENT",
    "createdAt": "2023-01-01T00:00:00Z",
    "lastLogin": "2023-01-01T00:00:00Z"
  }
  ```

## Security

### Authentication Flow

1. User registers or logs in
2. Server validates credentials
3. Server generates JWT and refresh tokens
4. Tokens are returned to client
5. Client includes JWT in Authorization header for subsequent requests
6. Server validates JWT on each request
7. When JWT expires, client uses refresh token to get new JWT

### Password Security

- Passwords are encrypted using BCrypt
- Minimum password length of 8 characters
- Password strength validation on registration

### Role-Based Access Control

The system supports four user roles:
- **STUDENT**: Access to learning content and assessments
- **TEACHER**: Access to student management and class analytics
- **DIRECTOR**: Access to school-wide analytics and reports
- **ADMIN**: Full system access including user management

## Database Schema

The User Service uses a PostgreSQL database with the following table:

```sql
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE
);
```

## Configuration

The service can be configured through the `application.yml` file:

```yaml
server:
  port: 8081

spring:
  application:
    name: user-service
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_users
    username: postgres
    password: admin
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect

jwt:
  secret: mySecretKey
  expiration: 86400000
  refresh-expiration: 604800000

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/