# TARL Auth Service - Spring Boot Implementation

This is the Spring Boot implementation of the authentication service for the TARL Platform.

## Setup

1. Install dependencies:
```bash
mvn clean install
```

2. Configure database in `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/tarl_users
spring.datasource.username=postgres
spring.datasource.password=postgres
```

3. Run the application:
```bash
mvn spring-boot:run
```

Or run the jar file:
```bash
java -jar target/auth-service-0.0.1-SNAPSHOT.jar
```

## API Endpoints

### Authentication

#### POST /api/auth/login
Login with email and password.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "password"
}
```

**Response:**
```json
{
  "token": "access_token",
  "refreshToken": "refresh_token",
  "userId": 1,
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "fullName": "John Doe",
  "role": "STUDENT"
}
```

#### POST /api/auth/register
Register a new user.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "password",
  "firstName": "John",
  "lastName": "Doe",
  "role": "STUDENT"
}
```

**Response:**
```json
{
  "token": "access_token",
  "refreshToken": "refresh_token",
  "userId": 1,
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "fullName": "John Doe",
  "role": "STUDENT"
}
```

#### POST /api/auth/logout
Logout the current user.

**Request:**
```json
// No body required
```

**Response:**
```json
{
  "message": "Déconnexion réussie"
}
```

#### POST /api/auth/refresh
Refresh the access token using the refresh token.

**Request:**
```json
{
  "refreshToken": "refresh_token"
}
```

**Response:**
```json
{
  "token": "new_access_token",
  "refreshToken": "new_refresh_token"
}
```

#### GET /api/auth/verify
Verify the access token.

**Request:**
```json
// No body required, but Authorization header with access token is needed
```

**Response:**
```json
{
  "valid": true,
  "email": "user@example.com",
  "role": "STUDENT",
  "userId": 1
}
```

### User Profile

#### GET /api/users/profile
Get the current user's profile.

**Request:**
```json
// No body required, but Authorization header with access token is needed
```

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "role": "STUDENT",
  "createdAt": "2023-01-01T00:00:00.000Z",
  "updatedAt": "2023-01-01T00:00:00.000Z"
}
```

#### PUT /api/users/profile
Update the current user's profile.

**Request:**
```json
{
  "firstName": "Jane",
  "lastName": "Smith",
  "email": "user@example.com"
}
```

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "firstName": "Jane",
  "lastName": "Smith",
  "role": "STUDENT",
  "createdAt": "2023-01-01T00:00:00.000Z",
  "updatedAt": "2023-01-01T00:00:00.000Z"
}
```

### Health Check

#### GET /api/health
Check if the service is running.

**Response:**
```json
{
  "status": "OK",
  "message": "TARL Auth Service is running"
}
```

## Troubleshooting

If you encounter a "Failed to fetch" error when trying to register or login:

1. Make sure the backend service is running:
   ```bash
   mvn spring-boot:run
   ```

2. Verify PostgreSQL is running and accessible

3. Check that the database `tarl_users` exists and has been initialized with the schema

4. Refer to `TROUBLESHOOTING.md` for detailed debugging steps

## Database Connection Testing

To test the database connection directly, you can use the provided test scripts:

### On Windows:
```bash
test-db-connection.bat
```

### On Linux/Mac:
```bash
chmod +x test-db-connection.sh
./test-db-connection.sh
```

These scripts will verify that:
- PostgreSQL service is running
- Database `tarl_users` exists
- Username `postgres` and password are correct

Common issues and solutions:
- "Connection refused" - Backend service not running
- Database connection failed - PostgreSQL not running or incorrect credentials
216 | - CORS errors - Check browser console and backend CORS configuration